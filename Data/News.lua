local _, ns = ...

--[[
"What's new" pages, one per release that reached CurseForge (newest first).
German clients get deDE, all other clients enUS. Icons are game icons (or the BGF logo).
]]

local ICON = {
	loot = "Interface\\Icons\\INV_Box_02",
	chips = "Interface\\Icons\\INV_Misc_Spyglass_02",
	tooltip = "Interface\\Icons\\INV_Misc_Note_01",
	score = "Interface\\Icons\\INV_Misc_Coin_02",
	save = "Interface\\Icons\\INV_Misc_Book_09",
	name = "Interface\\AddOns\\BetterGroupFinder\\Media\\Logo",
	list = "Interface\\Icons\\INV_Scroll_03",
	reason = "Interface\\Icons\\INV_Misc_Spyglass_03",
	whisper = "Interface\\Icons\\INV_Letter_01",
	map = "Interface\\Icons\\INV_Misc_Map_01",
	zone = "Interface\\Icons\\Ability_Hunter_Pathfinding",
	colors = "Interface\\Icons\\INV_Misc_Gem_Variety_01",
	discord = "Interface\\Icons\\INV_Letter_15",
	blessing = "Interface\\Icons\\Spell_Holy_SealOfSalvation",
	crit = "Interface\\Icons\\Spell_Nature_UnyeldingStamina",
	launch = "Interface\\Icons\\Spell_Holy_TurnUndead",
	world = "Interface\\Icons\\INV_Misc_Map_01",
}

ns.NEWS_ORDER = { "1.1.0", "1.0.2", "1.0.1", "1.0.0", "0.10.2", "0.10.1", "0.10.0", "0.9.0", "0.8.2", "0.8.1", "0.8.0" }
ns.NEWS_FIRST = "0.8.0"   -- welcome page for new users

ns.NEWS_UI = {
	enUS = {
		subtitle = "BGF - Better Group Finder Forever",
		show = "Show this after updates", hint = "(also in the options)",
		options = "Open options", ok = "Got it!",
		versions = "Versions", latest = "latest", first = "first release",
	},
	deDE = {
		subtitle = "BGF - Better Group Finder Forever",
		show = "Nach Updates anzeigen", hint = "(auch in den Optionen)",
		options = "Optionen", ok = "Alles klar!",
		versions = "Versionen", latest = "aktuell", first = "erste Version",
	},
}

ns.NEWS = {
	["1.1.0"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.world, title = "Search in all languages",
				text = "New globe button next to Refresh: one click searches the chosen category in every language your client offers, not only in your game language. The globe turns gold while the list shows groups in all languages. Refresh (Blizzard) goes back to your game language.",
				tip = "Hover the globe to see which languages are searched" },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.world, title = "In allen Sprachen suchen",
				text = "Neuer Weltkugel-Button neben Aktualisieren: Ein Klick sucht die gewählte Kategorie in allen Sprachen, die dein Client anbietet, nicht nur in deiner Spielsprache. Die Kugel wird golden, solange die Liste Gruppen in allen Sprachen zeigt. Aktualisieren (Blizzard) sucht wieder in deiner Spielsprache.",
				tip = "Mit der Maus über die Kugel: Dort steht, welche Sprachen durchsucht werden" },
		} },
	},
	["1.0.2"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.list, title = "Fix: scroll bar above the buttons",
				text = "The bottom end of the list's scroll bar, with its down arrow, reached into the \"Group Invite\" button. BGF's list now ends a little higher, so the scroll bar and the buttons no longer overlap." },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.list, title = "Behoben: Scrollbalken über den Buttons",
				text = "Das untere Ende des Scrollbalkens mit dem Pfeil nach unten ragte in den Button „Gruppeneinlad.“. BGFs Liste endet jetzt etwas höher, Scrollbalken und Buttons überlappen nicht mehr." },
		} },
	},
	["1.0.1"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.reason, title = "Fix: role chips count",
				text = "Solo, the role chips you set by hand are now your roles. Before, the role in Blizzard's Group Finder had to match too: with no role there and the healer chip on, BGF sorted out every group. All chips off now simply means roles are not filtered." },
			{ icon = ICON.tooltip, title = "Hint when no role is chosen",
				text = "No role in Blizzard's Group Finder? BGF counts you as damage and says so next to the role chips.",
				tip = "Pick your roles in the Group Finder or with the role chips" },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.reason, title = "Behoben: Rollen-Chips zählen",
				text = "Solo gelten die von Hand gesetzten Rollen-Chips jetzt als deine Rollen. Vorher musste auch die Rolle im Blizzard-Gruppenfinder passen: Ohne Rolle dort und mit Chip „Heiler“ hat BGF jede Gruppe aussortiert. Alle Chips aus heißt jetzt einfach: Es wird nicht nach Rollen gefiltert." },
			{ icon = ICON.tooltip, title = "Hinweis, wenn keine Rolle gewählt ist",
				text = "Keine Rolle im Blizzard-Gruppenfinder? BGF rechnet dann mit Schaden und sagt das neben den Rollen-Chips.",
				tip = "Rollen im Gruppenfinder oder über die Rollen-Chips wählen" },
		} },
	},
	["1.0.0"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.name, title = "BGF 1.0 for the launch of WoW Forever",
				text = "A short tour now shows new players the most important features. You saw it at login, and you can start it again any time.",
				tip = "Options › Restart tour" },
			{ icon = ICON.crit, title = "New chip: crit buff",
				text = "Moonkin Form and Leader of the Pack give the whole party +3 % crit. Both are druid talents, so BGF can only say \"may bring\"." },
			{ icon = ICON.launch, title = "Updated for the launch client",
				text = "Salvation is no longer taught, so its chip is gone; saved settings for it are cleaned up. Turn Undead notes that the Turn Evil talent makes it work on demons too." },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.name, title = "BGF 1.0 zum Start von WoW Forever",
				text = "Eine kurze Tour zeigt neuen Spielern jetzt die wichtigsten Funktionen. Du hast sie beim Login gesehen und kannst sie jederzeit neu starten.",
				tip = "Optionen › Tour erneut starten" },
			{ icon = ICON.crit, title = "Neuer Chip: Krit-Buff",
				text = "Mondkingestalt und Rudelführer geben der ganzen Gruppe +3 % Krit. Beides sind Druiden-Talente, BGF kann deshalb nur „evtl.“ sagen." },
			{ icon = ICON.launch, title = "Angepasst an den Launch-Client",
				text = "Rettung wird nicht mehr gelehrt, deshalb ist ihr Chip weg; gespeicherte Einstellungen dazu werden aufgeräumt. Untote vertreiben zeigt jetzt an, dass es mit dem Talent „Böses vertreiben“ auch auf Dämonen wirkt." },
		} },
	},
	["0.10.2"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.discord, title = "BGF is on Discord",
				text = "Report bugs, suggest features or just ask: join the BGF Discord.",
				tip = "discord.gg/4nPNJMYetV · copy it from the bottom of the options" },
			{ icon = ICON.blessing, title = "\"Salvation\" instead of \"Blessing of Salvation\"",
				text = "Blizzard renamed the paladin buff. The BGF chip now uses the new name, nothing else changes." },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.discord, title = "BGF auf Discord",
				text = "Fehler melden, Wünsche äußern oder einfach fragen: Komm auf den BGF-Discord.",
				tip = "discord.gg/4nPNJMYetV · zum Kopieren unten in den Optionen" },
			{ icon = ICON.blessing, title = "„Rettung“ statt „Segen der Rettung“",
				text = "Blizzard hat den Paladin-Buff umbenannt. Der Chip in BGF heißt jetzt auch so, sonst ändert sich nichts." },
		} },
	},
	["0.10.1"] = {
		options = "display",
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.colors, title = "Plain role icons if you like",
				text = "New option: turn off the class colour ring around the role icons in the list. Names keep their class colour.",
				tip = "Options › Display › Class colour ring around the role icons" },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.colors, title = "Rollensymbole ohne Farbring",
				text = "Neue Option: Den Ring in Klassenfarbe um die Rollensymbole in der Liste kannst du jetzt abschalten. Namen bleiben in Klassenfarbe.",
				tip = "Optionen › Anzeige › Rollensymbole in Klassenfarbe umranden" },
		} },
	},
	["0.10.0"] = {
		options = "chips",
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.map, title = "See where players are",
				text = "Every listing now shows the current zone next to the activity (for groups the leader's zone). Green = your zone.",
				tip = "No more inviting someone from the other side of the world" },
			{ icon = ICON.zone, title = "New chip \"Same zone\"",
				text = "Preferred: plus points for players in your zone. Required: only players in your zone. Great for quest and zone groups.",
				tip = "Filter bar › Abilities › Same zone" },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.map, title = "Sehen, wo die Spieler sind",
				text = "Jeder Eintrag zeigt jetzt neben der Aktivität die aktuelle Zone (bei Gruppen die des Anführers). Grün = deine Zone.",
				tip = "Kein Einladen mehr von der anderen Seite der Welt" },
			{ icon = ICON.zone, title = "Neuer Chip „Gleiche Zone“",
				text = "Bevorzugt: Pluspunkte für Spieler in deiner Zone. Benötigt: nur Spieler in deiner Zone. Ideal für Quest- und Zonengruppen.",
				tip = "Filterleiste › Fähigkeiten › Gleiche Zone" },
		} },
	},
	["0.9.0"] = {
		options = "chips",
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.loot, title = "Avoid loot competition",
				text = "New \"Loot\" chip: groups with players who need the same gear (same class, or same armour and main stat) rank lower, or are sorted out when set to required.",
				tip = "Shift-click the chip to check for a friend instead of yourself" },
			{ icon = ICON.chips, title = "Show only the chips you need",
				text = "Hide the favourites row, the abilities row, whole categories or single chips. Hidden chips count as ignored.",
				tip = "Options › Filter & Chips" },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.loot, title = "Loot-Konkurrenz vermeiden",
				text = "Neuer Chip „Loot“: Gruppen mit Spielern, die dieselbe Ausrüstung brauchen (gleiche Klasse oder gleiche Rüstung und Hauptwert), rutschen nach unten oder fliegen bei „benötigt“ raus.",
				tip = "Umschalt-Klick auf den Chip: für einen Freund statt für dich prüfen" },
			{ icon = ICON.chips, title = "Nur die Chips, die du brauchst",
				text = "Favoriten-Zeile, Fähigkeiten-Zeile, ganze Kategorien oder einzelne Chips ausblenden. Ausgeblendete zählen als egal.",
				tip = "Optionen › Filter & Chips" },
		} },
	},
	["0.8.2"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.tooltip, title = "Short chip tooltips",
				text = "Chips now show at a glance which classes bring what. Hold Shift for spells, levels and conditions.",
				tip = "Hover a chip and press Shift" },
			{ icon = ICON.score, title = "Coloured points",
				text = "Green = good fit, yellow = fits, grey = little benefit. The group value moved into the group tooltip." },
			{ icon = ICON.save, title = "Your own default filters",
				text = "\"Save\" stores the chips of a category as your default, \"Reset\" goes back to it.",
				tip = "Filter bar › Save · Reset" },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.tooltip, title = "Kurze Chip-Tooltips",
				text = "Chips zeigen auf einen Blick, welche Klassen was mitbringen. Mit gedrückter Umschalttaste: Zauber, Stufen, Bedingungen.",
				tip = "Über einen Chip fahren und Umschalt drücken" },
			{ icon = ICON.score, title = "Farbige Punkte",
				text = "Grün = passt gut, gelb = passt, grau = wenig Nutzen. Der Gruppenwert steht jetzt im Gruppen-Tooltip." },
			{ icon = ICON.save, title = "Eigene Standardfilter",
				text = "„Speichern“ legt die Chips einer Kategorie als deinen Standard fest, „Zurücksetzen“ kehrt dorthin zurück.",
				tip = "Filterleiste › Speichern · Zurücksetzen" },
		} },
	},
	["0.8.1"] = {
		enUS = { title = "What's new in BGF", items = {
			{ icon = ICON.name, title = "A new name",
				text = "Better Group Finder is now called \"BGF - Better Group Finder Forever\". Your settings and /bgf stay the same." },
		} },
		deDE = { title = "Neu in BGF", items = {
			{ icon = ICON.name, title = "Ein neuer Name",
				text = "Better Group Finder heißt jetzt „BGF - Better Group Finder Forever“. Deine Einstellungen und /bgf bleiben gleich." },
		} },
	},
	["0.8.0"] = {
		enUS = { title = "Welcome to BGF", items = {
			{ icon = ICON.list, title = "A compact group list",
				text = "Many more listings on screen, sorted by how much you or your group would fit in." },
			{ icon = ICON.chips, title = "Filters for classic-style groups",
				text = "Classes, buffs, dispels, crowd control, interrupts, battle res, summons – ignored, preferred or required.",
				tip = "Click the filter button next to refresh" },
			{ icon = ICON.reason, title = "Every score is explained",
				text = "Hover a listing to see why it ranks where it does. Nothing is hidden without a reason." },
			{ icon = ICON.whisper, title = "Invite + whisper in one click",
				text = "Message templates in your language, editable in the options.",
				tip = "Templates button below the list" },
			{ icon = ICON.discord, title = "Questions? Join the Discord",
				text = "Bugs, ideas and help: discord.gg/4nPNJMYetV",
				tip = "Copy the link from the bottom of the options" },
		} },
		deDE = { title = "Willkommen bei BGF", items = {
			{ icon = ICON.list, title = "Eine kompakte Gruppenliste",
				text = "Viel mehr Einträge auf einen Blick, sortiert danach, wie gut du oder deine Gruppe dazupasst." },
			{ icon = ICON.chips, title = "Filter für Gruppen im Classic-Stil",
				text = "Klassen, Buffs, Dispells, Kontrolle, Unterbrechen, Kampfwiederbelebung, Beschwören – egal, bevorzugt, benötigt.",
				tip = "Filter-Knopf neben „Aktualisieren“" },
			{ icon = ICON.reason, title = "Jede Bewertung wird erklärt",
				text = "Fahr über einen Eintrag und sieh, warum er dort steht. Nichts wird ohne Grund ausgeblendet." },
			{ icon = ICON.whisper, title = "Einladen + Flüstern mit einem Klick",
				text = "Nachrichtenvorlagen in deiner Sprache, anpassbar in den Optionen.",
				tip = "Knopf „Vorlagen“ unter der Liste" },
			{ icon = ICON.discord, title = "Fragen? Komm auf den Discord",
				text = "Fehler, Ideen und Hilfe: discord.gg/4nPNJMYetV",
				tip = "Link zum Kopieren unten in den Optionen" },
		} },
	},
}

-- Page and UI texts for the client language (German or English).
function ns.NewsLang()
	return ns.clientLocale == "deDE" and "deDE" or "enUS"
end
