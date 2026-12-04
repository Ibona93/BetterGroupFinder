local _, ns = ...

--[[
1.1.0: globe button "Search all languages" in the header, between Refresh and BGF's filter button.

One click starts the Group Finder search for the current category and activities in every
language the client offers (C_LFGList.GetAvailableLanguageSearchFilter). Blizzard's own search
always passes nil as language filter, i.e. only your game language.

Taint rules (see docs/DEVELOPMENT.md):
  * C_LFGList.Search is bound to a hardware event: it is only called from the OnClick of this
    button (a real mouse click), never from timers or events, and wrapped in pcall.
  * Nothing of Blizzard's frame is written (no LFGBrowseFrame.searching, no dropdown values):
    BGF keeps its own search state here. Blizzard's frame reads the results through its own
    LFG_LIST_SEARCH_RESULTS_RECEIVED handler as after any search.
  * The activity list for "nothing selected" is built here instead of calling
    LFGUtil_GetFilteredActivities (it reads CVarCallbackRegistry, a Blizzard table).
  * No SaveLanguageSearchFilter: the stored filter does not affect Blizzard's search anyway.
]]

local WS = {}
ns.WorldSearch = WS

WS.searching = false   -- our search is running (Blizzard's frame does not know about it)
WS.active = false      -- the list comes from an all-languages search (globe gold)
local searchCategory   -- category of the last all-languages search
local searchToken = 0  -- guards the timeout against an older search

local SEARCH_TIMEOUT = 10

-------------------------------------------------------------------------------
-- Data (pure, tested in tests/run.lua)
-------------------------------------------------------------------------------

-- Languages the client offers for the search, sorted, own language first.
function WS.Languages()
	local list = {}
	if C_LFGList and C_LFGList.GetAvailableLanguageSearchFilter then
		local ok, langs = pcall(C_LFGList.GetAvailableLanguageSearchFilter)
		if ok and type(langs) == "table" then
			for _, lang in ipairs(langs) do
				if type(lang) == "string" then list[#list + 1] = lang end
			end
		end
	end
	local own = GetLocale and GetLocale()
	table.sort(list, function(a, b)
		if a == own then return true end
		if b == own then return false end
		return a < b
	end)
	return list
end

-- { deDE = true, enUS = true, ... } as C_LFGList.Search expects it.
function WS.LanguageFilter(langs)
	local filter = {}
	for _, lang in ipairs(langs) do filter[lang] = true end
	return filter
end

local function suggestedFilterDisabled()
	if C_CVar and C_CVar.GetCVarBool then
		local ok, value = pcall(C_CVar.GetCVarBool, "disableSuggestedLevelActivityFilter")
		if ok then return value and true or false end
	end
	if GetCVarBool then
		local ok, value = pcall(GetCVarBool, "disableSuggestedLevelActivityFilter")
		if ok then return value and true or false end
	end
	return false
end

-- All activities of a category, like Blizzard's search does it when nothing is selected in the
-- activity dropdown: without "Show all level ranges" only the ones suggested for your level,
-- plus the activities of your own listing.
function WS.CategoryActivities(categoryID)
	local activities = {}
	if not (C_LFGList and C_LFGList.GetAvailableActivities) then return activities end
	local ok, list = pcall(C_LFGList.GetAvailableActivities, categoryID)
	if not ok or type(list) ~= "table" then return activities end

	local filterByLevel = not suggestedFilterDisabled()
	local level = UnitLevel and UnitLevel("player") or 0
	local own = {}
	if C_LFGList.GetActiveEntryInfo then
		local okEntry, entry = pcall(C_LFGList.GetActiveEntryInfo)
		if okEntry and entry and entry.activityIDs then
			for _, id in ipairs(entry.activityIDs) do own[id] = true end
		end
	end

	for _, id in ipairs(list) do
		local keep = true
		if filterByLevel and not own[id] then
			local info = C_LFGList.GetActivityInfoTable and C_LFGList.GetActivityInfoTable(id)
			if info then
				local minLevel, maxLevel = info.minLevelSuggestion or 0, info.maxLevelSuggestion or 0
				if (minLevel > 0 and minLevel > level) or (maxLevel > 0 and maxLevel < level) then
					keep = false
				end
			end
		end
		if keep then activities[#activities + 1] = id end
	end
	return activities
end

local function currentCategory()
	local f = LFGBrowseFrame
	if not (f and f.CategoryDropdown and f.CategoryDropdown.GetValue) then return 0 end
	local ok, value = pcall(f.CategoryDropdown.GetValue, f.CategoryDropdown)
	return ok and type(value) == "number" and value or 0
end

-- Copy of the activities chosen in Blizzard's dropdown (never hand Blizzard's table on).
local function selectedActivities()
	local f = LFGBrowseFrame
	local list = {}
	local selected = f and f.ActivityDropdown and f.ActivityDropdown.selectedValues
	if type(selected) == "table" then
		for _, id in ipairs(selected) do list[#list + 1] = id end
	end
	return list
end

-- Category, activities and language table for a search, or nil plus a reason.
function WS.BuildSearch()
	local category = currentCategory()
	if category <= 0 then return nil, "category" end
	local langs = WS.Languages()
	if #langs == 0 then return nil, "languages" end
	local selected = selectedActivities()
	local activities = selected
	if #activities == 0 then activities = WS.CategoryActivities(category) end
	return {
		category = category,
		activities = activities,
		languages = langs,
		filter = WS.LanguageFilter(langs),
	}
end

-------------------------------------------------------------------------------
-- Search state
-------------------------------------------------------------------------------

function WS.Reset()
	searchToken = searchToken + 1
	WS.searching = false
	WS.active = false
	searchCategory = nil
	WS.UpdateButton()
end

--[[
The globe stays gold as long as the list comes from the all-languages search. Ticking a single
activity in Blizzard's dropdown does NOT search (Blizzard only searches on category change, a whole
activity group, the dropdown's reset X, Refresh), so the list and the globe stay as they are
(Felix 04.12.2026: the globe went beige 5-10 s later, on the next server update, although the
list had not changed). Any new Blizzard search turns it beige at once:
  * WS.Poll (OnUpdate of the globe, only while it is gold and shown): Blizzard's frame is searching
  * WS.OnSearchFinished: results arrive that are not ours (search started while the window was closed)
  * Refresh button hook, category check here
]]
function WS.CheckState()
	if not (WS.active or WS.searching) then return end
	local f = LFGBrowseFrame
	if f and f.searching and not WS.searching then
		WS.Reset()
		return
	end
	if searchCategory and currentCategory() ~= searchCategory then
		WS.Reset()
	end
end

local POLL_INTERVAL = 0.2
local pollElapsed = 0
function WS.Poll(elapsed)
	if not WS.active or WS.searching then pollElapsed = 0 return end
	pollElapsed = pollElapsed + (elapsed or 0)
	if pollElapsed < POLL_INTERVAL then return end
	pollElapsed = 0
	local f = LFGBrowseFrame
	if f and f.searching then
		WS.Reset()
		ns.RequestRefresh()
	end
end

-- LFG_LIST_SEARCH_RESULTS_RECEIVED / LFG_LIST_SEARCH_FAILED
function WS.OnSearchFinished()
	if WS.searching then
		WS.searching = false
		WS.UpdateButton()
	elseif WS.active then
		WS.Reset()   -- results of a Blizzard search
	end
end

-- Only from the button's OnClick (hardware event).
function WS.Start()
	local L = ns.L
	local f = LFGBrowseFrame
	if not f or f.searching or WS.searching then return false end
	local search, reason = WS.BuildSearch()
	if not search then
		ns.Print(reason == "category" and L.WORLD_NEED_CATEGORY or L.WORLD_NO_LANGUAGES)
		return false
	end
	local ok, err = pcall(C_LFGList.Search, search.category, 0, 0, search.filter, false, nil, search.activities)
	if not ok then
		ns.Debug("all-languages search failed: " .. tostring(err))
		ns.Print(L.WORLD_FAILED)
		WS.Reset()
		return false
	end
	searchToken = searchToken + 1
	local token = searchToken
	WS.searching = true
	WS.active = true
	searchCategory = search.category
	WS.UpdateButton()
	ns.RequestRefresh()
	-- safety net: no result event (server did not answer) -> leave the "searching" state
	if C_Timer and C_Timer.After then
		C_Timer.After(SEARCH_TIMEOUT, function()
			if token == searchToken and WS.searching then
				WS.searching = false
				WS.UpdateButton()
				ns.RequestRefresh()
			end
		end)
	end
	return true
end

-------------------------------------------------------------------------------
-- Button
-------------------------------------------------------------------------------

local GOLD = { 1, 0.82, 0 }
local DARK = { 0.11, 0.09, 0.06 }
-- inactive icons in the muted beige of Blizzard's gear icon, gold while active or hovered
-- (Felix 04.12.2026: no glow, no extra frame - the colour alone shows the state)
WS.MUTED = { 0.66, 0.6, 0.5 }
WS.GOLD = GOLD
local WHITE = "Interface\\Buttons\\WHITE8X8"

-- Tints the gold parts of a drawn icon. White textures + SetVertexColor: recolouring with a second
-- SetColorTexture did not show in the client (filter funnel stayed one colour, Felix 04.12.2026).
function WS.Tint(parts, color)
	for _, t in ipairs(parts) do t:SetVertexColor(color[1], color[2], color[3], 1) end
end
local CIRCLE = "Interface\\AddOns\\BetterGroupFinder\\Media\\Circle"

local function disc(parent, w, h, color, sub)
	local t = parent:CreateTexture(nil, "ARTWORK", nil, sub)
	t:SetTexture(CIRCLE)
	t:SetVertexColor(color[1], color[2], color[3], 1)
	t:SetSize(w, h)
	t:SetPoint("CENTER", 0, 0)
	return t
end

-- Solid bar from a white texture, coloured with SetVertexColor (see WS.Tint).
function WS.Bar(parent, w, h, x, y, sub)
	local t = parent:CreateTexture(nil, "ARTWORK", nil, sub or 5)
	t:SetTexture(WHITE)
	t:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
	t:SetSize(w, h)
	t:SetPoint("CENTER", x, y)
	return t
end

-- Globe drawn from the circle texture: ring, meridian ellipse, equator and two latitudes.
-- Returns the coloured parts (the dark discs stay dark). Also used by the tour picture.
function WS.DrawGlobe(icon)
	local parts = {}
	parts[#parts + 1] = disc(icon, 14, 14, GOLD, 0)
	disc(icon, 12, 12, DARK, 1)
	parts[#parts + 1] = disc(icon, 6, 12, GOLD, 2)
	disc(icon, 4, 10, DARK, 3)
	parts[#parts + 1] = WS.Bar(icon, 1, 12, 0, 0, 4)
	parts[#parts + 1] = WS.Bar(icon, 12, 1, 0, 0, 4)
	parts[#parts + 1] = WS.Bar(icon, 9, 1, 0, 3, 4)
	parts[#parts + 1] = WS.Bar(icon, 9, 1, 0, -3, 4)
	return parts
end

function WS.CreateButton(parent, size, up, down)
	local L = ns.L
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(size, size)
	b:SetNormalTexture(up)
	b:SetPushedTexture(down)
	b:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")

	b.Icon = CreateFrame("Frame", nil, b)
	b.Icon:SetSize(14, 14)
	b.Icon:SetPoint("CENTER")
	-- 14 px and slightly toned down: Blizzard's 16 px refresh arrow has transparent padding and shading,
	-- a full 16 px bright globe made the button look bigger than Refresh (Felix, 04.12.2026)
	b.Icon:SetAlpha(0.9)
	b.Parts = WS.DrawGlobe(b.Icon)

	b:SetScript("OnMouseDown", function(self) self.Icon:SetPoint("CENTER", -1, -1) end)
	b:SetScript("OnMouseUp", function() WS.UpdateButton() end)
	b:SetScript("OnUpdate", function(_, elapsed) WS.Poll(elapsed) end)
	b:SetScript("OnClick", function()
		if PlaySound and SOUNDKIT then PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) end
		WS.Start()
	end)
	b:SetScript("OnEnter", function(self)
		self.hover = true
		WS.UpdateButton()
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(L.WORLD_BUTTON_TT, 1, 1, 1)
		local names = {}
		for _, lang in ipairs(WS.Languages()) do
			names[#names + 1] = ns.LANGUAGE_NAMES[lang] or lang
		end
		if #names > 0 then
			GameTooltip:AddLine(table.concat(names, ", "), GOLD[1], GOLD[2], GOLD[3], true)
		end
		GameTooltip:AddLine(L.WORLD_BUTTON_TT2, nil, nil, nil, true)
		if WS.active then
			GameTooltip:AddLine(L.WORLD_ACTIVE, 0.12, 1, 0.12, true)
		end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function(self)
		self.hover = false
		WS.UpdateButton()
		GameTooltip:Hide()
	end)
	WS.button = b
	WS.UpdateButton()
	return b
end

function WS.UpdateButton()
	local b = WS.button
	if not b then return end
	-- gold while the list comes from an all-languages search (or on hover), else muted like the gear
	local color = (WS.active or b.hover) and GOLD or WS.MUTED
	b.tint = color
	WS.Tint(b.Parts, color)
	b.Icon:ClearAllPoints()
	b.Icon:SetPoint("CENTER", 0, 0)
end
