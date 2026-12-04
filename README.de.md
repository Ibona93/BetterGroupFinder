# BGF - Better Group Finder Forever

🇬🇧 [English version](README.md)

Erweiterung für den Gruppenfinder von **WoW Forever**:
- intelligente Filter
- Bewertung der Gruppenzusammensetzung
- Nachrichtenvorlagen mit automatischem Versand
- übersichtliche zweizeilige Liste mit farbigen Punkten

Autor: **Ibona93** · Lizenz: MIT (siehe [`LICENSE`](LICENSE); mitgelieferte Schriften: SIL OFL 1.1)
Spielversion: WoW Forever **1.60.1, Interface 16001**

**Download:** [CurseForge](https://www.curseforge.com/projects/1736838) · **Feedback:** [GitHub Issues](https://github.com/Ibona93/BetterGroupFinder/issues)

---

## 1. Installation

**Empfohlen:** BGF über die CurseForge-App installieren. Die hält das Addon auch aktuell.

**Von Hand:**
1. Das Spiel schließen (oder später `/reload` eingeben).
2. Das ZIP entpacken. Heraus kommt der Ordner `BetterGroupFinder`.
3. Den Ordner in den Ordner `Interface\AddOns` deines WoW-Forever-Clients kopieren, also in den Client-Ordner, aus dem du Forever startest.
4. Der Ordner muss direkt `BetterGroupFinder.toc` enthalten. Ein Ordner `BetterGroupFinder\BetterGroupFinder\…` funktioniert nicht.
5. Im Charakterauswahl-Bildschirm unter **AddOns** „BGF - Better Group Finder Forever“ aktivieren.

Falls das Spiel das Addon als „veraltet“ markiert, hat sich nach einem Patch die Interface-Nummer geändert. Prüfen mit `/dump (select(4, GetBuildInfo()))` und die Zahl in der ersten Zeile der `.toc` anpassen, oder auf das nächste BGF-Update warten.

---

## 2. Funktionen im Überblick

| Bereich | Was BGF macht |
|---|---|
| Ergebnisliste | Eigene Liste im Gruppenfinder-Fenster in Blizzards Optik. Bereiche: **Gruppen**, **Spieler**, **Aussortiert** (eingeklappt, mit Begründung). Sortiert nach BGF-Punkten. |
| Fenstergröße | Das Fenster behält **Blizzards Originalbreite und -höhe**. Es wird nur höher, solange die Filterleiste offen ist (außerhalb des Kampfes). |
| Einträge | Zweizeilig: Name (+ Stufe, „Neue Spieler willkommen“) oben, Instanz darunter. Spielstil und Rollen-Icons mittig in der Zeile, jedes Rollen-Icon mit Ring in Klassenfarbe (abschaltbar unter Optionen › Anzeige). Bei Schlachtzügen erscheinen Rollenzahlen statt Einzel-Icons. |
| Punkte | Rechts der Nutzen („30“), farbig wie die M+-Wertung in Retail: grün = passt gut (ab 40), gelb = passt (15–39), grau = wenig Nutzen; bei Quests & Zonen neutral weiß. Der **Gruppenwert** („72 %“, wie vollständig die Gruppe schon ist) steht im Tooltip direkt unter dem Urteil. Abschaltbar in den Optionen; dort erklärt „Wie entstehen die Punkte?“ die Berechnung. |
| Schrift | Feste Größen wie bei Blizzard: Namen 14, alles andere 12. Schriftart wählbar (Standard: die WoW-Schrift). |
| Eigener Eintrag | Zeigt die Mitglieder deiner Gruppe (Klassenfarbe, Rolle), die noch fehlende Rolle als blasses Symbol und in Zeile 2 „Eure Einträge · Aktivität“. Ohne Punkte. |
| Abkürzungen | Passt ein Text nicht, kürzt BGF zuerst sinnvoll: „Höhlen d. Wehklagens“, „Ruinen v. Lordaeron“, „Aldarin S.“. Erst dann wird mit „…“ abgeschnitten. Der Tooltip zeigt immer die vollen Namen. |
| Alle Sprachen | Seit 1.1.0: Weltkugel-Button zwischen „Aktualisieren“ und dem Filter-Button. Ein Klick sucht die gewählte Kategorie (und Aktivitäten) in **allen Sprachen, die dein Client anbietet**; Blizzards Suche deckt nur deine Spielsprache ab. Die Kugel ist beige wie das Zahnrad und wird golden, solange die Liste aus so einer Suche stammt; jede neue Blizzard-Suche (Aktualisieren, andere Kategorie) macht sie wieder beige. Der Tooltip zeigt die Sprachen. |
| Filterleiste | Filter-Button (Trichter ohne Rahmen) rechts neben der Weltkugel: beige wie das Zahnrad, solange die Leiste zu ist, golden, wenn sie offen ist. Abgerundete Chips, Punkt = benötigt, Halbkreis = bevorzugt, Häkchen = gewählte Rolle, Stern = Favorit, türkiser Rand = mit ausgewählt. Eine eigene Zeile **Favoriten**, darunter die Kategorien **Klassen**, **Buffs**, **Dispells** und **Kampf & Hilfsmittel** zum Aufklappen. Zugeklappte Kategorien stehen nebeneinander (grau), mit Zähler für aktive Chips („+ Buffs (2)“); eine geöffnete bekommt eigene Zeilen und einen goldenen Kategorie-Chip. |
| Filter aus | Haken „BGF-Filter aktiv“ entfernen: die BGF-Ansicht bleibt, aber ohne Punkte, ohne Aussortieren, in Blizzards Reihenfolge. Die Leiste bleibt offen (Filter ausgegraut). |
| Notausgang | `/bgf off` zeigt Blizzards Originalliste (ohne Filterleiste und Filter-Button), `/bgf on` holt BGF zurück. |
| Bewertung | Automatisch aus deiner Sicht: solo „passe ich rein?“, in einer Gruppe „passt der zu uns?“. Zwei Gruppen werden auf einen Zusammenschluss geprüft. |
| Tooltip | Blizzards Tooltip (Mitglieder, Voicechat, Aktivität) plus darunter die BGF-Begründung: grün = Vorteil, rot = Abzug, grau = Lücke, orange = Ausschlussgrund. |
| Vorlagen-Button | Im Footer zwischen „Nachricht senden“ und „Gruppeneinladung“. Öffnet das Vorlagen-Menü; ein Klick auf eine Vorlage **sendet sofort**. |
| Rechtsklick auf Eintrag | Eigenes Kontextmenü: Nachricht senden, Einladen (wenn möglich), Vorlagen …, dazu „Melden …“ als Hinweis: Melden erlaubt Blizzard Addons nicht (`C_ReportSystem.SendReport` „Not allowed to be called by addons“), es geht in Blizzards Liste nach `/bgf off`. |
| Einführungs-Tour | Seit 1.0.0: Neue Spieler bekommen beim ersten Login statt „Neu in BGF“ eine kurze Tour (seit 1.1.0 7 Seiten): Punkte, Chips, Tooltip mit Umschalt, Filterleiste, Weltkugel (alle Sprachen), Vorlagen und Optionen. Alle bisherigen Nutzer sehen sie mit 1.0.0 einmal. Neu starten über Optionen › „Tour erneut starten“. |
| Neu in BGF | Nach einem Update erscheint beim Einloggen einmal ein kurzes Fenster „Neu in BGF“. Abschaltbar; die Hauptseite der Optionen zeigt dieselben Inhalte. |
| Sprachen | Oberfläche in allen Clientsprachen (10 Übersetzungen). Vorlagen: deine Spielsprache plus Englisch. |

---

## 3. Bedienung

### Filterleiste
- **Speichern · Zurücksetzen** (rechts in der ersten Zeile): „Speichern“ legt die Chips der gerade angezeigten Gruppenfinder-Kategorie als deinen eigenen Standard fest. „Zurücksetzen“ stellt die Chips dieser Kategorie auf deinen Standard zurück (ohne gespeicherten Standard: auf den eingebauten) und die Rollen auf automatisch; Favoriten und die anderen Kategorien bleiben. „Filter zurücksetzen“ in den Optionen setzt alle Kategorien zurück, „Standards wiederherstellen“ löscht deine eigenen Standards.
- **BGF-Filter aktiv:** schaltet Bewertung, Sortierung und Aussortieren ein oder aus. Die BGF-Ansicht und die Leiste bleiben.
- **Bewertung für:** deine Perspektive, z. B. „Jäger 22 · DPS“ oder „Deine Gruppe (3)“. Bei wenig Platz entfällt das Wort „Bewertung für:“.
- **Profil:** wird nicht angezeigt, folgt aber der Kategorie oben im Fenster (Dungeons, Schlachtzüge, sonstige). Jede Kategorie hat eigene Chip-Einstellungen.
- **Freier Platz für / Gesucht:** automatisch gesetzt (solo deine Rollen aus dem Gruppenfinder, in einer Gruppe die fehlenden Rollen). Ein Klick wechselt auf manuelle Auswahl; „Filter zurücksetzen“ in den Optionen stellt wieder auf automatisch. Das erklärt auch der Tooltip der Rollen-Chips. Solo gelten die Chips für dich: bei Gruppen als die Rolle, mit der du beitrittst; bei anderen Einzelspielern (ihr würdet eine Gruppe aufmachen) schränken sie den anderen nicht ein. Seit 1.0.1 gelten solo die von Hand gesetzten Chips als deine Rollen, auch wenn im Blizzard-Gruppenfinder etwas anderes oder nichts gewählt ist. Sind alle Rollen-Chips aus („keine Rolle gewählt“), wird nicht nach Rollen gefiltert. Ein oranger Hinweis neben den Chips erscheint, wenn dort keine Rolle gewählt ist oder im Blizzard-Gruppenfinder keine Rolle gewählt ist und die Chips automatisch stehen (BGF rechnet dann mit Schaden). In diesem Fall wählt ein Klick auf Tank oder Heiler nur diese Rolle.
- **Chips:** Linksklick wechselt zwischen *egal* (grau), *bevorzugt* (weiß, Halbkreis) und *benötigt* (gold, Punkt). **Rechtsklick** macht einen Chip zum Favoriten (Stern) oder entfernt ihn wieder; Favoriten stehen zusätzlich in der Favoriten-Zeile, es ist derselbe Chip. Start-Favoriten: Kontrolle, Unterbrechen, Kampfwiederbelebung, Angriffskraft, Mana. Der Tooltip eines Chips ist kurz: welche Klassen die Fähigkeit mitbringen, darunter „evtl.:“ für Klassen, die sie nur mit Talent, Begleiter, Form o. ä. haben, und der Hinweis „Umschalt gedrückt halten: Details“. Mit gedrückter Umschalttaste (live) zeigt er Klasse, Zauber und Lernstufe, bei Bedingungen mit Hinweis (z. B. „Krieger – Schildhieb ab Stufe 12 (nur mit Schild)“, „Priester – Stille ab Stufe 30 (Talent)“). Die Zaubernamen kommen aus dem Spiel, also in deiner Clientsprache.
- **Loot-Konkurrenz** (Chip „Loot“, Kategorie *Loot*, Start-Favorit): *bevorzugt* = Minuspunkte pro Konkurrent (−8, „evtl.“ −4), *benötigt* = Gruppen mit Konkurrent werden aussortiert („evtl.“ senkt nur die Punkte). Konkurrent ist, wer die gleiche Klasse hat oder die gleiche Rüstungsart (unter/ab Stufe 40: Jäger/Schamane Leder/Kette, Krieger/Paladin Kette/Platte) mit gleichem Hauptwert (aus Klasse und Rolle; Schamane als DD nur „evtl.“). Ringe, Halsketten, Umhänge und Waffen zählen nicht. Standardmäßig wird nur für dich geprüft; **Umschalt-Klick** auf den Chip öffnet ein Menü mit dir und deinen Gruppenmitgliedern zum An- und Abhaken (z. B. nur für einen Freund). Der Chip zeigt, für wen er gilt: „Loot (ich)“, „Loot (Thoradin)“, „Loot (2)“, „Loot (niemand)“.
- **Zonen:** Jeder Eintrag zeigt neben der Aktivität die aktuelle Zone (bei Gruppen die des Anführers – das Spiel meldet nur dessen Zone; auch im Tooltip), grün = deine Zone, grau = woanders. Chip **„Gleiche Zone“** (standardmäßig egal, direkt in der Fähigkeiten-Zeile): *bevorzugt* +6 für Spieler in deiner Zone, *benötigt* = nur Spieler in deiner Zone (unbekannte Zonen werden nicht aussortiert).
- **Angezeigte Chips** (Optionen → „Filter & Chips“): Favoriten-Zeile, Fähigkeiten-Zeile, einzelne Kategorien und Chips ausblenden. Ausgeblendet zählt als *egal*, auch über Verknüpfungen und Instanz-Hinweise; ohne Fähigkeiten-Zeile bleiben nur die Favoriten nutzbar.
- **Kategorien:** *Klassen* (9 Chips, „diese Klasse in der Gruppe“, von Haus aus *egal*), *Buffs* (Angriffskraft, Mana, Seelenstärke, Arkane Intelligenz, Mal der Wildnis, Segen der Könige, Krit-Buff, Göttlicher Willen, Furchtzauberschutz), *Dispells* (Fluch, Magie, Gift, Krankheit), *Kampf & Hilfsmittel* (Kontrolle, Unterbrechen, Kampfwiederbelebung, Gesundheitsstein, Beschwören). Der Tooltip eines Klassen-Chips zeigt kurz eine Zeile pro Bereich (nur bedingt verfügbare Fähigkeiten grau); mit Umschalt die Vollansicht mit allem, was die Klasse der Gruppe bringt: Bereiche Kampf & Hilfsmittel, Dispells, Buffs (goldene Überschriften), ein Zauber pro Zeile, Name weiß, Stufe grau, Bedingung orange, dahinter der Chip („– Kontrolle“) oder bei Buffs der Effekt in Hellblau („· Ausdauer +“). Am Ende steht türkis, was die Klasse mit auswählt.
- **Verknüpfung:** Ein Klassen-Chip wählt die Buffs seiner Klasse im gleichen Zustand mit aus (Krieger *benötigt* → Angriffskraft *benötigt*; Hexenmeister → Gesundheitsstein und Beschwören). Ein Chip, den nur eine Klasse bringt, wählt die Klasse mit aus (Seelenstärke → Priester). Keine Kettenreaktion. Mit ausgewählte Chips haben einen türkisen Rand; ein Klick darauf schaltet sie trotzdem ab („abgewählt trotz …“, gedämpft türkiser Rand und durchgestrichen), bis der auslösende Chip wieder aus ist. Mit ausgewählte Chips geben Punkte und Abzüge, sortieren aber nicht allein aus.
- **Vorrang:** Einträge, die alle Chips erfüllen, die du selbst auf *benötigt* gestellt hast, stehen in Gruppen und Spielern immer oben; die übrigen folgen mit dem Hinweis „Nachrangig“.

### Vorlagen-Button
| Auswahl | Was passiert | Menü-Überschrift |
|---|---|---|
| Gruppe, du bist solo | Beitrittsanfrage an den Gruppenleiter | „Beitrittsanfrage an …“ |
| Gruppe, du bist in einer Gruppe | Anfrage als Gruppe (Zusammenschluss) | „Anfrage als Gruppe an …“ |
| Einzelspieler, du darfst einladen | Einladung **und** Einladungsnachricht | „Einladen + Nachricht an …“ |

Aufbau des Menüs: weiße Überschrift (was passiert), darunter die Sprachen in Gold (deine Spielsprache, dann Englisch), darunter eingerückt die Vorlagen. Wer mit der Maus über eine Vorlage fährt, sieht den fertigen Text. Ist der Chat gerade gesperrt (Kampf in Instanzen) oder schlägt das Senden fehl, steht der Text fertig im Chatfenster; dann genügt Enter.

### Befehle
| Befehl | Wirkung |
|---|---|
| `/bgf` | Optionen öffnen |
| `/bgf off` / `/bgf on` | Notausgang: Blizzards Originalliste / BGF wieder an |
| `/bgf debug` | Debug-Ausgabe an/aus. Beim Hovern über einen Eintrag werden dessen Rohdaten (inkl. `mapID`, Spezialisierung) in den Chat geschrieben. |

### Optionen (`/bgf` oder Optionen → AddOns → BGF - Better Group Finder Forever)
- **Hauptseite:** Version, kurze Beschreibung, „Neu in BGF“ nach Updates anzeigen mit Knopf „Tour erneut starten“, darunter die Neuerungen der aktuellen Version direkt auf der Seite (Versionsabzeichen öffnet frühere Releases) und die Befehle.
- **Anzeige:** **Punkte anzeigen** (mit Button „Wie entstehen die Punkte?“), BGF-Bewertung im Tooltip, **Rollensymbole in Klassenfarbe umranden** (aus = kein Ring, wie bei Blizzard), Schriftart.
- **Filter & Chips:** BGF-Filter aktiv, angezeigte Zeilen/Kategorien/Chips, „Alle anzeigen“, „Filter zurücksetzen“, „Standards wiederherstellen“.
- **Nachrichtenvorlagen:** Sofort senden, Vorlagen je Sprache (die eigene Sprache ist vorausgewählt und hervorgehoben), „Vorlagen dieser Sprache zurücksetzen“.
- **Schriftart** (Anzeige) mit Vorschau:
  - im Spiel enthalten: Friz Quadrata (Standard), Arial Narrow, Morpheus, Skurri
  - mitgeliefert: Philosopher, PT Sans Narrow, Roboto Condensed, Noto Sans
  - zusätzlich alle Schriften aus **LibSharedMedia**, falls ein anderes Addon (z. B. Details, WeakAuras, ElvUI) sie mitbringt. Umgekehrt stellt BGF seine Schriften dort auch anderen Addons bereit.
  - Koreanische und chinesische Clients verwenden immer die Spielschrift.
- **Vorlagen** je Sprache (Spielsprache und Englisch): pro Vorlage ein **Name** (erscheint im Menü) und der **Text**. Leeres Feld = Standard. „Vorlagen dieser Sprache zurücksetzen“ setzt Namen und Texte zurück.

Platzhalter in Vorlagen:

| Platzhalter | Wird ersetzt durch |
|---|---|
| `{name}` | Empfänger |
| `{me}` | deinen Namen |
| `{class}` | deine Klasse (in der Sprache der Vorlage) |
| `{role}` | deine Rolle |
| `{level}` | deine Stufe |
| `{instance}` | die Aktivität; im englischen Text mit englischem Namen (eigene Namenstabelle nach Karten-ID, z. B. „Shadowfang Keep“ statt „Burg Shadowfang“) |
| `{group}` | deine Gruppe, z. B. „Krieger (Tank), Priester (Heiler)“ |

Alle Einstellungen werden accountweit in `WTF\Account\<Account>\SavedVariables\BetterGroupFinder.lua` gespeichert.

---

## 4. Filter- und Bewertungslogik

Die Logik liegt in `Logic/Scoring.lua` und ist reines Lua ohne Spiel-API (offline getestet).

**Wer ist Gastgeber, wer Gast?** Die größere Seite ist der Gastgeber, bei Gleichstand deine.
- Solo vs. Gruppe: Die Gruppe nimmt dich auf.
- Deine Gruppe vs. Einzelspieler: Ihr nehmt ihn auf.
- Gruppe vs. Gruppe: Zusammenschluss.

**Rollenziele:**
- Dungeon (5er): 1 Tank / 1 Heiler / 3 DPS, **streng**. Überzählige Rollen werden aussortiert.
- Schlachtzug:
  - 10er: 2 / 3 / 5
  - 20er: 3 / 5 / 12
  - 40er: 4 / 10 / 26
  - Andere Größen werden anteilig skaliert. Überzählige Rollen geben nur Abzug.
- Quests & Zonen / Benutzerdefiniert: keine Rollenziele, keine Rollenprüfung (Rollen-Chips ausgegraut), keine Abzüge für gleiche Klasse oder fehlenden Nutzen, kein Aussortieren wegen 0 Punkten.

Spieler mit mehreren angebotenen Rollen bekommen zuerst einen freien Tank- oder Heilerplatz (knappe Rollen), dann DPS.

**Punkte:**

| Faktor | Punkte |
|---|---|
| Füllt fehlenden Tank / Heiler | +40 |
| Füllt fehlenden DPS-Platz | +20 |
| Bringt fehlende Fähigkeit | + Gewicht (×1,5 bei „benötigt“, ×1,5 bei Instanz-Hinweis) |
| Fähigkeit nur „möglich“ (Talent/Begleiter/Schild/Kreaturtyp) | + halbes Gewicht; im Tooltip mit der echten Bedingung, z. B. „bringt evtl. Unterbrechen (Talent)“ |
| Gruppe wäre vollständig | +10 |
| Zusammenschluss möglich | +5 |
| Weitere gleiche Klasse ohne neuen Nutzen | −10 (Schlachtzug −5) |
| Kein neuer Nutzen | −5 (Schlachtzug −2) |
| Stufe außerhalb der Empfehlung | −8 |
| Überzählige Rolle im Schlachtzug | −8 |
| „Benötigt“ fehlt noch oder ist nur „möglich“, aber es sind Plätze frei | − halbes Gewicht |

**Gewichte der Fähigkeiten:**

| Fähigkeit | Gewicht |
|---|---|
| Kontrolle | 10 |
| Unterbrechen | 8 |
| Beschwören | 7 |
| Fluch entfernen, Magie bannen, Kampfwiederbelebung, jede Klasse (Klassen-Chips) | 6 |
| Gift heilen, Krankheit heilen | 5 |
| Seelenstärke, Furchtzauberschutz | 4 |
| Mal der Wildnis, Segen der Könige, Gesundheitsstein | 3 |
| Angriffskraft, Mana, Arkane Intelligenz, Krit-Buff, Göttlicher Willen | 2 |

Im Schlachtzug zählt eine Klasse nur einmal: Ist schon ein Druide dabei, bringt ein zweiter für den Druiden-Chip nichts mehr.

**Aussortiert** (in den Bereich „Aussortiert“, nie unsichtbar) werden:
- zu viele Spieler zusammen
- kein Platz für die Rolle (mit Angabe, welche Rolle noch gesucht wird)
- Rolle nicht gesucht (manuelle Rollen-Auswahl)
- eine selbst auf *benötigt* gestellte Fähigkeit oder Klasse fehlt (oder ist nur „möglich“) und kann nicht mehr dazukommen: kein Platz frei, oder keine Klasse, die sie mitbringt, kann eine der noch offenen Rollen spielen („Benötigt: Magier passt auf keinen freien Platz mehr“)
- Stufe unter der Mindeststufe der Aktivität
- passt nicht zum Aktivitätsfilter, nicht mehr gelistet
- **0 Punkte oder weniger** („Kein echter Mehrwert“)

**Gruppenwert** (nur bei Gruppen, nur mit Rollenzielen, also nicht bei Quests & Zonen):
- 60 % Rollen: besetzte Plätze im Verhältnis zum Ziel, Tank- und Heilerplätze zählen doppelt.
- 40 % Fähigkeiten: alle Fähigkeiten, die nicht auf „egal“ stehen (plus Instanz-Hinweise), gewichtet wie oben; „möglich“ zählt halb.
- Der Tooltip zeigt die Details: „Gruppenwert 72 %: Rollen 3/5, Fähigkeiten 2/3“.

Werden alle Treffer aussortiert, erscheint oben der Hinweis „Alle X Treffer wurden aussortiert – Filter lockern?“.

**Fähigkeiten:**
- Eigener Charakter: BGF prüft dein Zauberbuch. Das gilt aber nur, wenn die Klassik-Spell-IDs in Forever erkannt werden. Sonst fällt BGF auf Klasse + Stufe zurück, siehe `/bgf debug` → „spellbook check“.
- Andere Spieler: Klasse + Stufe. Talente, Begleiter, Schild oder Kreaturtyp machen eine Fähigkeit nur „möglich“.
- Talente stammen aus den Talentbäumen der Forever-Beta (Build 1.60.1.70291): frühestens ab Stufe 10 + 5 × (Reihe − 1). Hast du selbst das Talent gelernt, zählt es bei dir als sicher.
- Aufgenommene Talente: Erschütternder Schlag (Krieger), Buße (Paladin), Streuschuss, Einschüchterung und Aura des Volltreffers (Jäger), Stille (Priester), Totem der Manaflut (Schamane), Wilde Attacke (Druide).
- Eine vorhandene Fähigkeit wird nicht noch einmal als fehlend oder als Vorteil gezählt.

**Instanz-Hinweise** (`Data/Profiles.lua`): Für bekannte Instanzen werden bestimmte Fähigkeiten höher gewichtet und auch dann berücksichtigt, wenn sie auf „egal“ stehen. Beispiele sind Gift und Magie in den Höhlen des Wehklagens oder Krankheit und Fluch in Stratholme. Für Furcht-Instanzen (Schwarzfelstiefen, Geschmolzener Kern, Onyxias Hort, Pechschwingenhort) wird Furchtzauberschutz berücksichtigt. Neue Forever-Instanzen kannst du dort ergänzen. Die `mapID` liefert `/bgf debug`.

**Unbekannte Daten:**
- Fehlen Klasse oder Rolle, wird das als „? …“ gekennzeichnet und nicht geraten.
- Sind die Mitgliederdaten gesperrt (Chat-Sperre im Kampf in Instanzen), zeigt BGF das als Hinweis an und bewertet erst danach wieder.

---

## 5. Bekannte Einschränkungen

- **Sprache des Gegenübers** liefert die API nicht. Darum wählst du im Menü zwischen deiner Sprache und Englisch.
- **Spezialisierung und Talente** fremder Spieler sind nicht verfügbar: Das Feld `specName` enthält in der Beta nur den Klassennamen. Talentabhängige Fähigkeiten zählen deshalb nur als „möglich“.
- **Talentdaten** stammen aus [talentsforever.com](https://talentsforever.com/) (Daten aus dem Beta-Client, Build 1.60.1.70291, Lizenz CC BY 4.0), geprüft an einzelnen Wowhead-Forever-Zauberseiten. Bis zum Release (4. November 2026) können sich Talente noch ändern. Die Lernstufe von Hieb (Druide) ist aus Classic übernommen und nicht für Forever bestätigt.
- **Fähigkeitentabelle** (`Data/Abilities.lua`): Lernstufen und Spell-IDs stammen aus WoW Classic.
  - Zaubernamen im Tooltip liefert das Spiel (`C_Spell.GetSpellName`). Kennt Forever eine ID nicht, zeigt BGF den Namen aus der Tabelle: auf Deutsch, in allen anderen Sprachen auf Englisch.
  - Für Forever bestätigt: kein Kampfrausch/Heldentum, Furchtzauberschutz für alle Priester ab 20, Segen der Könige (20) sowie Göttlicher Willen (30) ohne Talent, kein Stich des Flügeldrachen. Rettung wird im Launch-Client nicht mehr gelehrt (Server-Hotfixes vom 30./31.10.2026, per Datamining), deshalb ist ihr Chip seit 1.0.0 weg. Neue Gruppen-Buffs per Talent: Mondkingestalt (Gleichgewicht, 40) und Rudelführer (Wilder Kampf, 30), +3 % Krit, als Chip *Krit-Buff* („evtl.“). Untote vertreiben wirkt mit dem Vergeltungs-Talent „Böses vertreiben“ auch auf Dämonen.
  - Nach Klassenpatches muss die Tabelle eventuell angepasst werden.
- **Schlachtzüge** gibt es in der Beta noch nicht; die Schlachtzug-Logik ist nur offline getestet.
- **Karten-IDs:** Forever nutzt die Classic-IDs (geprüft: Burg Shadowfang 33, Todesminen 36, Höhlen des Wehklagens 43); Ruinen von Lordaeron hat 2999. Instanz-Hinweise und Namenstabelle bauen darauf auf. Flügel werden nur aus dem Deutschen übersetzt.
- **Eigene Menüs:** Vorlagen-Menü und Schriftarten-Liste sind eigene, einfache Fenster (`UI/Popup.lua`), nicht Blizzards Menüsystem. Mit `/console taintLog 1` stürzte der Beta-Client (1.60.1.70291) ab, wenn ein Addon-Knopf ein Blizzard-Menü öffnete (Assertion in `ldebug.c`). Auch das Rechtsklick-Menü auf Einträgen ist ein eigenes Menü. Escape schließt BGF-Fenster über eine eigene Tastenabfrage (außerhalb des Kampfes), nicht über Blizzards Liste `UISpecialFrames`.
- **Keine Kategorie vorausgewählt:** Blizzard startet ohne Kategorie, BGF zeigt dann den Hinweis „Wähle oben links eine Kategorie“. Vorauswählen kann BGF sie nicht: Die Suche ist geschützt und würde durch einen Addon-Wert blockiert.
- **Keine Hooks auf Blizzard-Funktionen:** BGF folgt dem Gruppenfinder über dessen Ereignisse (Suchergebnisse empfangen, Suche fehlgeschlagen, Eintrag geändert) und hängt sich nur an Fenster-Skripte (Öffnen, Schließen, Aktualisieren-Knopf). Mit eingeschaltetem Taint-Log brach der Beta-Client sonst Blizzards Aufrufkette beim Öffnen des Reiters ab.
- **Sprachen außer Deutsch/Englisch** sind maschinengestützt übersetzt. Korrekturen von Muttersprachlern sind sehr willkommen.
- **Fensterhöhe:** Mit offener Filterleiste ändert BGF die Höhe von Blizzards Fenster, nur außerhalb des Kampfes, um Taint zu vermeiden.
- **Spaltenbreiten und Abkürzungen** sind gegen geschätzte Schriftbreiten getestet, nicht im Client gemessen.
- **Die Suche** startet BGF nur, wenn du auf die Weltkugel (alle Sprachen) klickst: Das Spiel erlaubt das nur aus einem echten Mausklick. Alles andere läuft über Blizzards Aktualisieren-Button und Auswahlfelder, die BGF unverändert lässt.
- **Einladen** ist wie bei Blizzard nur für Einzelspieler möglich. Gruppen erreicht man über die Anfrage an den Leiter.

---

## 6. Feedback und Mitmachen

- **GitHub Issues:** [github.com/Ibona93/BetterGroupFinder/issues](https://github.com/Ibona93/BetterGroupFinder/issues)
- **CurseForge:** Kommentare auf der Projektseite

Bei Lua-Fehlern bitte einen Screenshot oder den Text aus BugSack mitschicken. Tests, Dateiübersicht und die Testliste fürs Spiel stehen (auf Englisch) in [`docs/DEVELOPMENT.md`](docs/DEVELOPMENT.md).

---

## 7. Änderungen

**1.1.0**
- Neuer Weltkugel-Button „In allen Sprachen suchen“ neben Aktualisieren, so groß wie Aktualisieren; der Filter-Button ist jetzt ein Trichter ohne Rahmen, der golden wird, solange die Filterleiste offen ist. Die Kugel: Ein Klick sucht die gewählte Kategorie in allen Sprachen, die dein Client anbietet (z. B. Englisch, Deutsch, Französisch, Spanisch, Russisch, Portugiesisch), nicht nur in deiner Spielsprache. Die Kugel wird golden, solange die Liste Gruppen in allen Sprachen zeigt, und wieder beige, sobald Blizzard sucht (Aktualisieren, andere Kategorie, eine ganze Aktivitätsgruppe); einen einzelnen Dungeon anzuhaken startet keine Suche, Liste und Kugel bleiben dann. Der Tooltip zeigt die Sprachen.
- Vorlagen: {instance} kennt jetzt auch die neuen Forever-Dungeons (Halle der Thanen, Ausgrabungsstätte: Sumpfland, Dalaran, Die Versunkene Stadt, Feste Krol'dok, Gefängnis von Alcaz, Schwarzschlundfeste, Terrasse des Formers) und die Schlachtfelder; englische Vorlagen schreiben also z. B. „Alcaz Prison“ statt „Gefängnis von Alcaz“. `/bgf check` listet jetzt auch Gruppenfinder-Instanzen, für die BGF keine Namen kennt.
- Der Discord-Server ist geschlossen: Der Link ist aus den Optionen, der Einführungs-Tour (die letzte Seite zeigt jetzt die Optionen) und den „Neu in BGF“-Seiten verschwunden. Feedback: Kommentare auf CurseForge oder GitHub Issues.
- Einführungs-Tour: neue Seite „In allen Sprachen suchen“ (jetzt 7 Seiten); die Seite zur Filterleiste und die Willkommensseite verweisen auf den Trichter neben der Weltkugel.

**1.0.2**
- Fehler behoben: Das untere Ende des Scrollbalkens (mit dem Pfeil nach unten) ragte in den Button „Gruppeneinlad.“. BGFs Liste endet jetzt 22 px höher, über der Linie oberhalb der Buttons. Blizzards eigene Liste (`/bgf off`) hat dieselbe Überschneidung; BGF lässt Blizzards Fenster unverändert.

**1.0.1**
- Fehler behoben: Solo gelten die von Hand gesetzten Rollen-Chips jetzt als deine Rollen. Vorher musste zusätzlich die Rolle im Blizzard-Gruppenfinder passen; ohne Rolle dort (zählt als Schaden) und mit Chip „Heiler“ wurde jede Gruppe mit „Schaden wird nicht gesucht“ aussortiert.
- Fehler behoben: Sind alle Rollen-Chips aus, wird nicht mehr jede Gruppe aussortiert, sondern einfach nicht nach Rollen gefiltert.
- Oranger Hinweis neben den Rollen-Chips, wenn im Blizzard-Gruppenfinder keine Rolle gewählt ist (BGF rechnet dann mit Schaden) oder alle Rollen-Chips aus sind.

**1.0.0** (Start von WoW Forever)
- Einführungs-Tour: Ein kleines Fenster mit sechs Seiten erklärt Punkte, Chips, den Tooltip mit Umschalt, die Filterleiste mit eigenem Standard, Nachrichtenvorlagen und die Optionen. Neuinstallationen bekommen sie beim ersten Login statt „Neu in BGF“; mit 1.0.0 sehen sie alle bisherigen Nutzer einmal. Neu starten über die Optionen-Hauptseite.
- Neuer Chip *Krit-Buff*: Mondkingestalt und Rudelführer geben der Gruppe +3 % Krit (Druiden-Talente, daher nur „evtl.“).
- Rettung wird im Launch-Client nicht mehr gelehrt (Server-Hotfixes vom 30./31.10.2026), der Chip ist deshalb weg; gespeicherte Einstellungen dazu werden aufgeräumt.
- Untote vertreiben zeigt an, dass es mit dem Vergeltungs-Talent „Böses vertreiben“ auch auf Dämonen wirkt.

**0.10.2**
- Discord-Link ganz unten auf der Optionen-Hauptseite (mit 1.1.0 wieder entfernt).
- Blizzard hat „Segen der Rettung“ in „Rettung“ umbenannt (Beta-Build vom 16.10.2026, gleiche Zauber-ID 1038). Chip-Name in allen 10 Sprachen angepasst.

**0.10.1**
- Neue Option „Rollensymbole in Klassenfarbe umranden“ (Optionen › Anzeige, standardmäßig an). Aus = die Rollensymbole in der Liste haben keinen Ring in Klassenfarbe mehr, wie bei Blizzard. Namen bleiben in Klassenfarbe.

**0.10.0**
- Aktuelle Zone in der Liste (grün = deine Zone) und im Tooltip (bei Gruppen die des Anführers); neuer Chip „Gleiche Zone“ (bevorzugt: Pluspunkte, benötigt: nur Spieler in deiner Zone).

**0.9.0**
- Neuer Chip „Loot“ (Loot-Konkurrenz vermeiden): Minuspunkte oder Aussortieren für Spieler mit gleicher Klasse bzw. gleicher Rüstung und gleichem Hauptwert; Umschalt-Klick wählt, für wen geprüft wird (du, Gruppenmitglieder).
- Optionen „Angezeigte Chips“: Favoriten-Zeile, Fähigkeiten-Zeile, Kategorien und einzelne Chips ausblenden (zählen dann als egal).
- Optionen aufgeteilt in eine Hauptseite und die Unterseiten „Anzeige“, „Filter & Chips“ (mit den Häkchen für angezeigte Zeilen, Kategorien und Chips; ersetzt das Fenster „Angezeigte Chips“) und „Nachrichtenvorlagen“.
- Stufen: kein Abzug mehr für deine eigene Stufe bzw. die deiner Gruppe und für überlevelte Spieler; nur andere Spieler unter dem empfohlenen Bereich bekommen −8.
- Der Loot-Chip steht ohne eigenen Klapp-Chip direkt in der Fähigkeiten-Zeile.
- Fenster „Neu in BGF“: erscheint einmal pro neuer Version direkt beim Einloggen (nach einem Kampf, falls du kämpfend einloggst; nicht bei Instanz-Ladebildschirmen). Neue Nutzer sehen „Willkommen bei BGF“. Ein Klick auf die Version oben rechts zeigt die Seiten früherer Releases (ab 0.8.0). Deutsch bei deutschem Client, sonst Englisch. Abschaltbar im Fenster und in den Optionen; die Hauptseite der Optionen zeigt dieselben Inhalte.

**0.8.2**
- Chip-Tooltips kurz: Fähigkeiten zeigen die Klassen (darunter „evtl.:“ für Talent, Begleiter, Form), Klassen eine Zeile pro Bereich. Umschalt gedrückt halten zeigt die Details (Zauber, Stufe, Bedingungen), live; ein Hinweis steht im Tooltip.
- Punkte ohne „+“ und farbig: grün ab 40, gelb 15–39, grau darunter (Quests neutral). Der Gruppenwert in Prozent steht jetzt im Tooltip statt in der Liste.
- Eigener Standard: „Speichern“ in der Filterleiste legt die Chips einer Kategorie als deinen Standard fest, „Zurücksetzen“ kehrt dorthin zurück. In den Optionen: „Standards wiederherstellen“.

**0.8.1**
- Neuer Name: „BGF - Better Group Finder Forever“ (Addon-Liste, Optionen); Chat-Präfix und Filter-Tooltip heißen jetzt „BGF“. Ordner, Einstellungen und `/bgf` bleiben gleich.

**0.8.0** – erste öffentliche Beta
- MIT-Lizenz (`LICENSE`), Release-ZIP ohne Testdateien.

**0.7.9**
- Eigener Eintrag zeigt die Mitglieder deiner Gruppe, die fehlende Rolle blass und die Aktivität („Eure Einträge · Todesminen“).

**0.7.8**
- Rollenanzeige: bis 5 Mitglieder Icons (auch bei Quests, die 40 melden), Zahlen erst ab 6; „/40“ nur bei Schlachtzügen; Spielstil überlappt die Zahlen nicht mehr.
- Eigenes Kontextmenü beim Rechtsklick auf Einträge (Nachricht, Einladen, Vorlagen, Hinweis zum Melden) statt Blizzards Menü.
- Escape ohne Blizzards `UISpecialFrames`-Liste: BGF erscheint im Taint-Log nur noch beim Slash-Befehl und beim Öffnen der Optionen.

**0.7.7**
- Hinweis in der leeren Liste, solange keine Kategorie gewählt ist.
- Filterleiste wird bei jeder Aktualisierung neu angeordnet: keine zu großen oder zu kleinen Abstände zwischen Chips mehr nach einem Kategoriewechsel.

**0.7.6**
- Ereignisse statt Hooks auf Blizzards Listen- und Knopf-Funktionen: kein Fehler mehr beim Öffnen des Reiters mit eingeschaltetem Taint-Log.

**0.7.5**
- „Zurücksetzen“ direkt in der Filterleiste (nur die angezeigte Kategorie).
- Vorlagen-Menü und Schriftarten-Liste als eigene Menüs statt Blizzards Menüsystem: behebt den Spielabsturz mit eingeschaltetem Taint-Log.

**0.7.4**
- Quests & Zonen / Benutzerdefiniert: keine Rollenprüfung (Rollen-Chips ausgegraut), keine Abzüge für gleiche Klasse, nichts wird wegen 0 Punkten aussortiert.
- Rollen-Chips je nach Blickrichtung: Solo gegenüber anderen Einzelspielern schränken sie deren Rolle nicht mehr ein (Heiler wurden fälschlich aussortiert).
- Autor: Ibona93.

**0.7.3**
- Schriftarten-Auswahl zeigt jeden Eintrag jetzt wirklich in seiner eigenen Schrift (0.7.0 nutzte eine Funktion, die Blizzards Menü verbietet).

**0.7.2**
- Chips, die trotz Verknüpfung abgewählt sind, haben einen gedämpft türkisen Rand und sind durchgestrichen.

**0.7.1**
- Geöffnete Kategorie-Chips sind golden statt grau.
- Tooltips ohne Fließtext: ein Zauber pro Zeile, farbig (Name weiß, Stufe grau, Bedingung orange, Effekt hellblau). Klassen-Tooltips in Bereichen wie die Filterleiste, mit dem Chip, für den der Zauber zählt, und „Wählt mit aus: …“.
- Kurze Effekte bei Buffs und Hilfsmitteln („Ausdauer +“, „Alle Werte +10 %“, „Bedrohung −30 %“ …) in allen Sprachen.

**0.7.0**
- Chips in Kategorien: Favoriten (eigene Zeile), Klassen, Buffs, Dispells, Kampf & Hilfsmittel. Kategorien klappen auf; eine geöffnete bekommt eigene Zeilen, zugeklappte zeigen die Zahl aktiver Chips.
- Favoriten per Rechtsklick (Stern), Start: Kontrolle, Unterbrechen, Kampfwiederbelebung, Angriffskraft, Mana.
- Wieder da: Gesundheitsstein, Beschwören; neue Buff-Chips Seelenstärke, Arkane Intelligenz, Mal der Wildnis, Segen der Könige, Segen der Rettung, Göttlicher Willen, Furchtzauberschutz.
- Verknüpfung: Klasse → ihre Buffs, Buff einer einzigen Klasse → Klasse; mit ausgewählte Chips türkis, per Klick trotzdem abwählbar.
- „Benötigt“ prüft die offenen Rollen: Ein Magier passt nicht auf einen Heilerplatz.
- Vorrang: Einträge, die alles Benötigte bringen, stehen oben.
- Englische Vorlagen nennen den englischen Instanznamen.
- Schriftarten-Auswahl zeigt jede Schrift in ihrer eigenen Schrift.

**0.6.0**
- Filterleiste: sichtbar sind nur noch Kontrolle, Unterbrechen, Kampfwiederbelebung, Angriffskraft und Mana. „+ mehr“ (Fluch, Magie, Gift, Krankheit) und neu „+ Klassen“ klappen auf; zugeklappt ist alles versteckt, die Zahl am Klappchip zeigt aktive Chips.
- Neue Klassen-Chips für alle 9 Klassen („diese Klasse in der Gruppe“, Gewicht 6, Standard *egal*). Der Tooltip zeigt, was die Klasse bringt. Die bisherigen Chips Priester/Magier/Druide (Buffs) und „Beschwören & Gesundheitssteine“ gehen darin auf; ihre alten Einstellungen werden nicht übernommen.
- Paladin: Segen der Könige und der Rettung; Priester: Göttlicher Willen ergänzt.
- Talente der Forever-Beta als „möglich (Talent)“: Erschütternder Schlag, Buße, Streuschuss, Einschüchterung, Aura des Volltreffers, Stille, Totem der Manaflut, Wilde Attacke. Dazu Zaubersperre und Verführung (Begleiter), Hieb (Bärform), Winterschlaf (Wildtiere/Drachkin).
- Begründung im Tooltip nennt die echte Bedingung statt „Talent oder Begleiter“.
- „Benötigt“ ist strenger: „möglich“ reicht nicht mehr.
- Grauer Rollen-Hinweis und Profilanzeige aus der Filterleiste entfernt; der Hinweis steht jetzt im Tooltip der Rollen-Chips.
- Quelle der Talentdaten: talentsforever.com (CC BY 4.0).

**0.5.0**
- Buff-Chips, die nur eine Klasse bringt, heißen wie die Klasse: Priester, Magier, Druide. Buffs mehrerer Klassen nach dem Zweck: Angriffskraft und neu **Mana** (Segen der Weisheit, Totem der Manaquelle; in Schlachtzügen bevorzugt, sonst egal).
- Alle Chip-Tooltips im Format „Klasse – Zauber ab Stufe N“, mit Bedingung (nur mit Schild, nur Untote, Teufelsjäger …). Zaubernamen aus dem Spiel.
- Priester-Chip: Furchtzauberschutz als eigener Zauber ab Stufe 20 aufgeführt.
- Erklärung „Wie entstehen die Punkte?“ neu gegliedert: Abschnitte mit Überschriften, Werte in eigener Spalte, Farben (Plus grün, Abzüge rot, Aussortiert orange), Gewichtstabelle aus den aktuellen Chip-Namen. Alle Sprachen.

**0.4.0**
- Kompaktansicht entfernt; nur noch die zweizeilige Ansicht. Zeile „Ansicht“ aus der Filterleiste entfernt.
- Gruppenwert in Prozent unter dem Nutzen (nur bei Gruppen), Details im Tooltip. Bei Einzelspielern steht der Nutzen mittig. „Punkte anzeigen: aus“ blendet beides aus.
- Spielstil vertikal mittig auf Höhe der Rollen-Icons.
- Filter zusammengefasst: „Beschwören & Gesundheitssteine“ und „Ausdauer & Furchtschutz“. Alte Einstellungen werden übernommen (die stärkere gewinnt).
- Tooltip auf den Fähigkeiten-Chips: welche Klassen, ab welcher Stufe, was nur „möglich“ ist.
- Schriftgröße fest (Namen 14, Rest 12): Einstellung und `/bgf font` entfernt. Schriftart bleibt wählbar.
- Erklärung „Wie entstehen die Punkte?“ in allen Sprachen angepasst.

**0.3.0**
- Logo in der Addon-Liste.
- Schrift wie Blizzard: Namen 14, Rest 12; Grundgröße 9–14 einstellbar. Bestehende Einstellungen werden einmalig auf 12 gesetzt.
- Zusätzliche Abkürzungsstufe für lange Wörter („Höhlen d. Wehkl.“).
- Filter-Button kleiner (Zahnrad frei) und eingedrückt statt umrahmt; Ansichts-Button entfernt, Ansicht wieder als Zeile in der Filterleiste.
- „BGF-Filter aktiv“ aus: BGF-Ansicht bleibt (ohne Punkte, ohne Aussortieren, Blizzards Reihenfolge). Blizzards Liste erscheint nie mehr unter der Filterleiste.
- `/bgf off` als Notausgang zu Blizzards Originalliste.
- Option „Punkte anzeigen“ und Erklärung „Wie entstehen die Punkte?“ (alle Sprachen).

**0.2.0**
- Fenster bleibt in Originalbreite; kein Greifpunkt/Skalieren mehr. Höher wird es nur mit offener Filterleiste.
- Einheitliche Schriftgröße (9–11), `/bgf font`; Spalten neu verteilt; Abkürzungen für Instanzen und Namen.
- Schriftart wählbar (Spiel, mitgeliefert, LibSharedMedia), Standard: WoW-Schrift.
- Filterleiste im Stil des Mockups: Pillen-Chips, Symbole, „+ mehr“.
- Filter-Button ohne Doppelrahmen, neuer Ansichts-Button; Zeile „Ansicht“ entfernt.
- „BGF-Filter aktiv“ abwählen lässt die Leiste offen (ausgegraut); gelber Rahmen zeigt den echten Zustand.
- +/- in den Bereichsköpfen korrigiert; Murloc-Symbol direkt hinter dem Namen; Spielstil in der Normalansicht in Zeile 1.
- Button „Anfrage“ heißt jetzt „Vorlagen“; Menü mit weißer Überschrift, Sprachen als Zwischenüberschriften, eingerückten Vorlagen; nur Spielsprache + Englisch.
- Vorlagen-Namen in den Optionen editierbar.
- Fehler behoben: LibSharedMedia wurde falsch angesprochen (vom Rauchtest gefunden).

**0.1.0** – erste Version.
