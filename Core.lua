local ADDON_NAME, ns = ...

--[[
Core: saved settings, locale, events, slash command and refresh scheduling.
The Group Finder ("Blizzard_GroupFinder_VanillaStyle") is load-on-demand, so the UI is
attached when that addon loads.
]]

local BLIZZ_ADDON = "Blizzard_GroupFinder_VanillaStyle"

ns.DEFAULTS = {
	schema = 7,
	enabled = true,         -- "BGF filter active": rating, sorting, sorting out
	uiEnabled = true,       -- /bgf on|off: BGF list at all (off = Blizzard's original list)
	showScores = true,
	filterOpen = false,
	font = "friz",
	favorites = ns.DEFAULT_FAVORITES,  -- chips shown in the favourites row (right click)
	openCategories = {},               -- expanded chip categories in the filter bar
	linkOverrides = {},                -- [profile][chip] = true: switched off despite a link
	userDefaults = {},                 -- [profile] = { states, overrides }: own default for "Reset"
	tourSeen = false,                  -- 1.0.0: intro tour shown once (instead of "What's new")
	showWhatsNew = true,               -- "What's new" window after updates (lastSeenVersion: last shown)
	lootFor = {},                      -- loot competition checked for: ["@self"] = false, [name] = true
	showFavRow = true,                 -- options "Shown chips": favourites row
	showAbilityRow = true,             --   abilities row (categories)
	hiddenCategories = {},             --   [category] = true
	hiddenChips = {},                  --   [chip] = true
	autoSend = true,
	showReasons = true,
	classColorRings = true,           -- 0.10.1: class colour ring around the role icons in the list
	abilityStates = ns.DEFAULT_ABILITY_STATES,
	roleChips = {},
	collapsed = { excluded = true },
	templates = {},
	templateNames = {},
	debug = false,
}

-- Drops settings of chips that no longer exist (renamed or removed in an update).
function ns.CleanAbilityStates(states)
	for _, profile in pairs(states or {}) do
		for id in pairs(profile) do
			if not ns.ABILITY_BY_ID[id] then profile[id] = nil end
		end
	end
end

-------------------------------------------------------------------------------
-- Locale
-------------------------------------------------------------------------------

ns.clientLocale = ns.NormalizeLocale(GetLocale and GetLocale() or "enUS")

local function buildLocale()
	local base = ns.Locales.enUS or {}
	local own = ns.Locales[ns.clientLocale] or {}
	ns.L = setmetatable({}, {
		__index = function(_, key)
			return own[key] or base[key] or key
		end,
	})
end
buildLocale()

-- Localized ability and role names for the UI.
-- Buffs only one class brings are named after that class.
function ns.AbilityName(id)
	local ability = ns.ABILITY_BY_ID and ns.ABILITY_BY_ID[id]
	if ability and ability.class then return ns.ClassName(ability.class) end
	return ns.L["AB_" .. id]
end

function ns.RoleName(role)
	local words = ns.Words[ns.clientLocale] or ns.Words.enUS
	local global = (role == "TANK" and _G.TANK) or (role == "HEALER" and _G.HEALER) or (role == "DAMAGER" and _G.DAMAGER)
	return global or (words and words.roles[role]) or role
end

function ns.ClassName(class)
	local names = _G.LOCALIZED_CLASS_NAMES_MALE
	local words = ns.Words[ns.clientLocale] or ns.Words.enUS
	return (names and names[class]) or (words and words.classes[class]) or ns.Words.enUS.classes[class] or class
end

-- Options "Shown chips": a hidden chip counts as "ignored" everywhere (links, instance hints).
-- Without the abilities row only the favourites stay usable.
function ns.ChipVisible(id)
	local db = ns.db
	if not db then return true end
	local ability = ns.ABILITY_BY_ID[id]
	if not ability then return false end
	if db.hiddenChips[id] then return false end
	if db.hiddenCategories[ability.category] and not ns.INLINE_CATEGORIES[ability.category] then return false end
	if db.showAbilityRow then return true end
	return db.showFavRow and db.favorites[id] and true or false
end

-- Score colour by verdict, like the M+ score in Retail: green good, yellow fits, grey little
-- benefit. Quests & custom have no role rules, so their points stay neutral white.
ns.SCORE_COLORS = {
	VERDICT_GOOD = { 0.12, 1, 0.12 },
	VERDICT_OK = { 1, 0.82, 0 },
	VERDICT_LOW = { 0.62, 0.62, 0.62 },
	neutral = { 0.92, 0.92, 0.92 },
}
function ns.ScoreColor(result)
	if not result or result.relaxed then return ns.SCORE_COLORS.neutral end
	return ns.SCORE_COLORS[result.verdict or "VERDICT_LOW"] or ns.SCORE_COLORS.VERDICT_LOW
end

-- Formats a reason tuple { kind, key, args... } for display.
function ns.FormatReason(reason)
	local key = reason[2]
	local args = {}
	for i = 3, #reason do
		local v = reason[i]
		if type(v) == "string" then
			if v:sub(1, 5) == "cond:" then
				local keys = {}
				for condKey in v:sub(6):gmatch("[^,]+") do keys[#keys + 1] = condKey end
				v = ns.ConditionText({ cond = keys }) or ""
			elseif v == "@self" then
				v = ns.L.LOOT_YOU
			elseif ns.ABILITY_BY_ID[v] then
				v = ns.AbilityName(v)
			elseif v == "TANK" or v == "HEALER" or v == "DAMAGER" then
				v = ns.RoleName(v)
			elseif RAID_CLASS_COLORS and RAID_CLASS_COLORS[v] then
				v = ns.ClassName(v)
			end
		end
		args[#args + 1] = v
	end
	local ok, text = pcall(string.format, ns.L[key], unpack(args))
	return ok and text or ns.L[key]
end

-------------------------------------------------------------------------------
-- Languages for templates
-------------------------------------------------------------------------------

-- Languages offered for templates: your client language plus English as fallback.
function ns.TemplateLanguages()
	local list = { ns.DefaultTemplates[ns.clientLocale] and ns.clientLocale or "enUS" }
	if list[1] ~= "enUS" then list[2] = "enUS" end
	return list
end

-- Display name of a template (editable), default "Friendly" / "Short".
function ns.GetTemplateName(lang, key)
	local user = ns.db and ns.db.templateNames[lang]
	if user and user[key] and user[key] ~= "" then return user[key] end
	local tone = key:match("_(%a+)$")
	return ns.L["TONE_" .. (tone or "friendly")]
end

function ns.GetTemplate(lang, key)
	local user = ns.db and ns.db.templates[lang]
	if user and user[key] and user[key] ~= "" then return user[key] end
	local defaults = ns.DefaultTemplates[lang] or ns.DefaultTemplates.enUS
	return defaults[key] or ns.DefaultTemplates.enUS[key]
end

-------------------------------------------------------------------------------
-- Refresh scheduling
-------------------------------------------------------------------------------

local refreshPending = false

function ns.RequestRefresh()
	if refreshPending then return end
	refreshPending = true
	C_Timer.After(0.05, function()
		refreshPending = false
		if ns.UI and ns.UI.Refresh then
			local ok, err = pcall(ns.UI.Refresh)
			if not ok then
				ns.Debug("refresh failed: " .. tostring(err))
				if ns.db and ns.db.debug then geterrorhandler()(err) end
			end
		end
	end)
end

-------------------------------------------------------------------------------
-- Events
-------------------------------------------------------------------------------

local frame = CreateFrame("Frame")
ns.eventFrame = frame

local function attachUI()
	if ns.UI and not ns.UI.attached and LFGBrowseFrame then
		local ok, err = pcall(ns.UI.Setup)
		if not ok then
			ns.Print("UI setup failed: " .. tostring(err))
			geterrorhandler()(err)
		end
	end
end

local function isBlizzLoaded()
	if C_AddOns and C_AddOns.IsAddOnLoaded then
		return C_AddOns.IsAddOnLoaded(BLIZZ_ADDON)
	end
	return LFGBrowseFrame ~= nil
end

frame:SetScript("OnEvent", function(_, event, arg1)
	if event == "ADDON_LOADED" then
		if arg1 == ADDON_NAME then
			BetterGroupFinderDB = BetterGroupFinderDB or {}
			local isNew = next(BetterGroupFinderDB) == nil
			ns.isNewInstall = isNew
			local oldSchema = BetterGroupFinderDB.schema or 0
			ns.db = ns.MergeDefaults(BetterGroupFinderDB, ns.DEFAULTS)
			ns.db.scale = nil -- removed in 0.2.0
			if not isNew and oldSchema < 6 then
				ns.db.compact = nil          -- 0.4.0: only the two-line view
				ns.db.fontSize = nil         -- 0.4.0: fixed sizes like Blizzard (names 14, rest 12)
				ns.db.showAllAbilities = nil -- 0.7.0: categories instead of "+ more"
				ns.db.showClasses = nil
				ns.db.schema = 6
			end
			if not isNew and (ns.db.schema or 0) < 7 then
				ns.db.favorites.loot = true   -- 0.9.0: new loot competition chip, shown as favourite
				ns.db.schema = 7
			end
			ns.CleanAbilityStates(ns.db.abilityStates)
			if ns.Fonts then ns.Fonts.RegisterShared() end
			if isBlizzLoaded() then attachUI() end
		elseif arg1 == BLIZZ_ADDON then
			attachUI()
		end
	elseif event == "PLAYER_LOGIN" then
		if isBlizzLoaded() then attachUI() end
	elseif event == "PLAYER_REGEN_DISABLED" then
		if ns.UI and ns.UI.OnCombatStart then ns.UI.OnCombatStart() end
	elseif event == "PLAYER_REGEN_ENABLED" then
		if ns.UI and ns.UI.OnCombatEnd then ns.UI.OnCombatEnd() end
		ns.RequestRefresh()
	elseif event == "LFG_LIST_SEARCH_RESULTS_RECEIVED" or event == "LFG_LIST_SEARCH_FAILED" then
		if ns.WorldSearch then ns.WorldSearch.OnSearchFinished() end
		ns.RequestRefresh()
	elseif event == "PLAYER_LEVEL_UP" or event == "SPELLS_CHANGED" then
		ns.Engine.InvalidateSpellCheck()
		ns.RequestRefresh()
	else
		ns.RequestRefresh()
	end
end)

for _, event in ipairs({
	"ADDON_LOADED", "PLAYER_LOGIN", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED",
	"PLAYER_LEVEL_UP", "SPELLS_CHANGED", "GROUP_ROSTER_UPDATE", "LFG_LIST_ROLE_UPDATE",
	"LFG_LIST_SEARCH_RESULT_UPDATED", "LFG_LIST_ACTIVE_ENTRY_UPDATE",
	-- the list follows the Group Finder through its events (no hooks on Blizzard functions)
	"LFG_LIST_SEARCH_RESULTS_RECEIVED", "LFG_LIST_SEARCH_FAILED",
}) do
	pcall(frame.RegisterEvent, frame, event)
end

-------------------------------------------------------------------------------
-- Slash command
-------------------------------------------------------------------------------

-- Hidden "/bgf check" (1.0.0): after a game patch, lists every spell ID from Data/Abilities.lua
-- the client does not know, plus build and interface number. Only reads spell data.
function ns.CheckSpells(verbose)
	local ids, missing = {}, {}
	for key, spell in pairs(ns.SPELLS) do ids[spell.id] = ids[spell.id] or key end
	for class, list in pairs(ns.CLASS_ABILITIES) do
		for _, e in ipairs(list) do
			for _, id in ipairs(e.spells or {}) do ids[id] = ids[id] or (class .. " " .. (e.sp or e.a)) end
		end
	end
	local api, total = _G.C_Spell, 0
	for id, label in pairs(ids) do
		total = total + 1
		local name
		if api and api.GetSpellName then
			local ok, n = pcall(api.GetSpellName, id)
			if ok then name = n end
		end
		if type(name) ~= "string" or name == "" then missing[#missing + 1] = { id = id, label = label } end
	end
	table.sort(missing, function(a, b) return a.id < b.id end)
	if verbose then
		local version, build, _, interface = "?", "?", nil, "?"
		if GetBuildInfo then version, build, _, interface = GetBuildInfo() end
		ns.Print(("check: client %s.%s, interface %s, BGF %s"):format(tostring(version), tostring(build),
			tostring(interface), ns.VERSION))
		for _, m in ipairs(missing) do ns.Print(("  missing spell %d (%s)"):format(m.id, m.label)) end
		ns.Print(("check: %d of %d spell IDs found"):format(total - #missing, total))
	end
	return missing, total
end

-- 1.1.0: Group Finder activities with an instance (map ID) BGF has no English/German name for
-- ({instance} in templates of the other language keeps the client name there).
function ns.CheckInstances(verbose)
	local missing, seen = {}, {}
	local api = C_LFGList
	if not (api and api.GetAvailableCategories and api.GetAvailableActivities and api.GetActivityInfoTable) then
		return missing
	end
	local okCats, cats = pcall(api.GetAvailableCategories)
	for _, cat in ipairs(okCats and type(cats) == "table" and cats or {}) do
		local okActs, acts = pcall(api.GetAvailableActivities, cat)
		for _, id in ipairs(okActs and type(acts) == "table" and acts or {}) do
			local info = api.GetActivityInfoTable(id)
			local mapID = info and info.mapID or 0
			local name = info and (info.fullName or "") or ""
			-- zones (quests, 0 players) have a map ID too, but no instance name to translate
			if mapID > 0 and (info.maxNumPlayers or 0) > 0 and not seen[mapID] then
				seen[mapID] = true
				local known = ns.INSTANCE_NAMES[mapID] ~= nil
				if not known and ns.clientLocale == "deDE" then
					for _, n in pairs(ns.INSTANCE_NAMES) do
						if n.deDE ~= "" and name:find(n.deDE, 1, true) then known = true break end
					end
				end
				if not known then missing[#missing + 1] = { mapID = mapID, name = name, maxPlayers = info.maxNumPlayers } end
			end
		end
	end
	table.sort(missing, function(a, b) return a.mapID < b.mapID end)
	if verbose then
		for _, m in ipairs(missing) do
			ns.Print(("  unknown instance: map %d \"%s\" (%s players)"):format(m.mapID, m.name, tostring(m.maxPlayers or "?")))
		end
		ns.Print(("check: %d instances without template names"):format(#missing))
	end
	return missing
end

SLASH_BETTERGROUPFINDER1 = "/bgf"
SlashCmdList.BETTERGROUPFINDER = function(msg)
	msg = (msg or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
	local L = ns.L
	if msg == "on" then
		ns.db.uiEnabled = true
		ns.Print(L.SLASH_ON)
		if ns.UI and ns.UI.ApplyEnabled then ns.UI.ApplyEnabled() end
	elseif msg == "off" then
		ns.db.uiEnabled = false
		ns.Print(L.SLASH_OFF)
		if ns.UI and ns.UI.ApplyEnabled then ns.UI.ApplyEnabled() end
	elseif msg == "debug" then
		ns.db.debug = not ns.db.debug
		ns.Print(ns.db.debug and L.DEBUG_ON or L.DEBUG_OFF)
		if ns.db.debug then
			ns.Print(("version %s, client %s, lockdown %s"):format(ns.VERSION, ns.clientLocale,
				tostring(ns.Engine.IsLockedDown())))
		end
	elseif msg == "check" then
		ns.CheckSpells(true)
		ns.CheckInstances(true)
	elseif msg == "help" or msg == "?" then
		ns.Print(L.SLASH_HELP)
	else
		if ns.Options and ns.Options.Open then ns.Options.Open() else ns.Print(L.SLASH_HELP) end
	end
end
