# MATRIX 5.9.0 FINAL · Befehle

[EN](commands.md) · [PL](commands-pl.md) · [IT](commands-it.md) · **DE**

[Benutzerhandbuch](user-guide-de.md) · [Menüübersicht](menu-map-de.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Entwicklungsplan](roadmap-de.md) · [Skriptübersicht](source-map-de.md) · [Versionshinweise](release-5.9.0-de.md)

## [5.9.0 FINAL](release-5.9.0-de.md) · Split View

Klicke mit der rechten Maustaste auf einen Kanal in der Seitenleiste. **Sticky Vertical** fixiert ihn links, **Sticky Horizontal** oben. Weitere Kanäle öffnen sich im freien Bereich.

```text
/matrix split vertical
/matrix split horizontal
/matrix split sticky vertical 3
/matrix split sticky horizontal 3
/matrix split next
/matrix split unstick
/matrix split remember on
/matrix split remember off
/matrix split off
```

---

**Umstieg von 5.7.0** · Prüfe `/matrix logs status`. MATRIX verwendet jetzt die globale Irssi-Einstellung `autolog`. Falls bisher nur MATRIX deine Gespräche protokolliert hat, prüfe die Auswahl der Gespräche und aktiviere die Aufzeichnung mit `/matrix logs on`. Mit `/save` speicherst du deine Irssi-Einstellungen.

**Alt+← / Alt+→** wechselt in MATRIX zwischen privaten Gesprächen. In Red Pill durchläufst du zyklisch die verbundenen Kanäle nach Fensternummer, ohne Status und private Fenster. Falls das Terminal die Tasten abfängt, verwende `/matrixnavleft` und `/matrixnavright`. Entwürfe und Cursorpositionen bleiben beim jeweiligen Gespräch, auch bei gleichnamigen Kanälen in verschiedenen Netzen.

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

`/matrix colours` zeigt den aktuellen Modus. `/matrix colours 256` stellt die erweiterte Palette wieder her. `/matrix colours auto` wertet `TERM` aus Sicht von Irssi aus, auch in GNU Screen. Die Wahl gilt für die gesamte Sitzung. ANSI 16 nutzt die Palette des Terminals. Die genauen Farbtöne hängen von dessen Einstellungen ab.

Sichere das aktive Profil mit **Save As**. **Menu → Manage profiles → Factory reset → Reset default** ersetzt `default` in beiden Paletten, deaktiviert Auto Save sowie beide Privacy-Timer und setzt die Notizoptionen zurück. Andere Profile, Notizen, Erinnerungszeiten und Irssi-Autolog bleiben erhalten. `/matrix profile reset` wirkt sofort.

Führe die Befehle in Irssi mit deinen Zielen aus. `/matrixhelp`, `/matrix help` und Menu → System → Help geben sechs Projektlinks aus. Prüfe bei Bedarf das Statusfenster.

| Befehl | Aktion |
| --- | --- |
| `Ctrl+R` · `Ctrl+B` | Irssi in voller Breite ↔ MATRIX (Desktop) |
| `/matrixhelp` · `/matrix help` | Nur Projektlinks |
| `/matrix` · `/matrix doctor` | Status und Diagnose |
| `/matrix menu` · `/matrix menu off` | Menu öffnen oder schließen |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Nach Netz, Nummer oder Text suchen |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Nächstes Netz und Kanalwechsel |
| `/matrixnavleft` · `/matrixnavright` | Private Fenster in MATRIX, Kanäle in Red Pill |
| `/collapse IRCnet` · `/expand IRCnet` | Netz ein- oder ausklappen |
| `/matrix controls full` · `/matrix controls off` | P/M/H ein- oder ausblenden |
| `/pin 24` · `/unpin 24` | Kanal anheften oder lösen |
| `/mute 24 30m` · `/mute #linux` · `/unmute 24` | Meldungen stummschalten. Einheiten s, m, h und d |
| `/hide 24 26` · `/unhide 24` · `/unhide all` | Namen und Themen aus- oder einblenden |
| `/matrixundo` | Letzten Kanaltausch rückgängig machen |
| `/netbars refresh` · `/netbars rebuild` | Leiste aktualisieren oder neu aufbauen |
| `/clientsmap` · `/clientsmap all` | Netzstatistik abrufen |
| `/clientsreset` · `/clientsreset all` | Aktivitätszähler hier oder überall zurücksetzen |
| `/inbox` · `/inbox more` · `/inbox prev` · `/inbox off` | Inbox und Seitenwechsel |
| `/inbox 24` · `/matrix next` · `/matrix unread` | Eintrag, nächste Meldung oder ungelesene Chats |
| `/pmunread` · `/pmclear alice` · `/pmclear all` | PM-Markierungen anzeigen oder ohne Schließen löschen |
| `/pmtest alice` | Testmeldung erzeugen |
| `/prvguard status` · `/prvguard on` · `/prvguard off` · `/prvguard unlock` | PM-Schutz und zeitweise Sperren |
| `/prvguard ctcp limit` · `/prvguard ctcp strict` · `/prvguard ctcp block` · `/prvguard ctcp off` | CTCP-Regel wählen |
| `/prvguard purge` | Schließt alle PMs, auch ungelesene |
| `/nickmenu alice` · `/matrix whois active` · `/matrix whois status` | Nickmenü und WHOIS-Ziel |
| `/nicklist` · `/nicklist help` · `/nicklist screen` · `/nicklist fifo` · `/nicklist off` | Nicklistenbefehle, Ausgabe und Hilfe |
| `/nicklist sort rank` · `/nicklist sort activity` · `/findnick ali` · `/findnick` | Sortieren, weitersuchen, Suche beenden |
| `/nicklist scroll 10` · `/nicklist screensize` · `/nicklist update` | Scrollen, Größe messen, aktualisieren |
| `/nickalign left` · `/nickalign right` · `/matrix nickcolors mixed` · `/matrix nickcolors style` | Namen ausrichten und Farben wählen |
| `/matrixmouse status` · `/matrixmouse on` · `/matrixmouse off` · `/matrixmouse precise` · `/matrixmouse offset 0` | Maussteuerung und Ausrichtung |
| `/matrixmousexterm` · `/matrixmousesgr` | Interne Mausbefehle. Nicht manuell belegen |
| `/matrixformats` | Uhr, Eingabezeile und Formate erneut anwenden |
| `/matrix style dark` · `/matrix colours` · `/matrix colours auto` · `/matrix colours 16` · `/matrix colours 256` | Stil und Terminalfarben |
| `/matrix on` · `/matrix off` · `/matrix join` · `/matrix window` · `/matrix duration 400` | Übergänge und Dauer in ms (180–900) |
| `/matrix screen on` · `/matrix screen off` · `/matrix screen input on` | Effekte und Eingabe in Screen |
| `/matrix motion on` · `/matrix motion off` · `/matrix input on` · `/matrix input off` · `/matrix input test` · `/matrix input duration 60` | Animation und Tippblitz in ms (20–120) |
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect random` · `/matrix effect off` · `/matrix effect on` | Kanalhintergrund |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Rain-Einstellungen |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Stars-Einstellungen |
| `/gaway Back in 10 minutes` · `/gaway off` | Away in allen Netzen setzen oder beenden |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Leerlaufzeit, Grund und Hinweis |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Abdecken, freigeben oder Effekt wählen |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | Einmal- und Leerlauftimer in Minuten |
| `/matrix logs on` · `/matrix logs off` · `/matrix logs status` | Irssi-Autolog prüfen, ein- oder ausschalten. [Menu → System → Logs → Logging](user-guide-de.md#ch-26) |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | Profile anzeigen, speichern und laden |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Umbenennen und Auto Save einstellen |
| `/matrix profile import` · `/matrix profile reset` | Farbimport oder sofortiges Zurücksetzen. Zuerst mit Save As sichern |

## Mobile Ansicht und SSH

**Mobile Auto · Touch On** · MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen.

Das Kürzel `/mm` gilt nur in Mobile und nur, wenn es frei ist. Ist es belegt, nutze `/matrix mobile menu` oder ersetze `/mm` in den Beispielen durch `/matrix mobile`. Die Ansicht gilt für die laufende Skriptsitzung. Nach erneutem Laden startet Auto.

| Befehl | Funktion |
| --- | --- |
| `/matrix mobile status` | Größe, Ansicht und Touch-Status prüfen |
| `/matrix mobile auto` · `/matrix mobile on` · `/matrix mobile off` | Automatisch wechseln, Mobile erzwingen oder auf Desktop bleiben |
| `/matrix mobile touch on` · `/matrix mobile touch off` · `/matrix mobile touch status` | Touch einschalten, ausschalten oder prüfen |
| `/mm` · `/mm menu` · `/mm x` | Mobile Ansicht öffnen oder schließen |
| `/mm c` · `/mm n` · `/mm a` | Gespräche, Namen oder Hinweise anzeigen |
| `/mm +` · `/mm -` | Nächste oder vorherige Seite |
| `/mm go 2` · `/mm go 2.1` | Fenster oder Eintrag in einem gemeinsam genutzten Fenster auswählen |
| `/mm net` · `/mm next` | Nächstes Netzwerk oder nächstes ungelesenes Gespräch |
| `/mm up` · `/mm down` · `/mm live` | Zehn Zeilen zurück, zehn vor oder zum aktuellen Chat |
| `/mm notes` · `/mm read 1` | Notizen anzeigen oder nach ID lesen |
| `/mm new` · `/mm remind 30` | Notiz schreiben oder Erinnerung in Minuten einstellen |
| `/mm r` · `/mm ack 1` | Fällige Erinnerungen anzeigen oder angegebene ID bestätigen |
| `/matrix cursor status` · `/matrix cursor block` · `/matrix cursor underscore` | Cursorform prüfen oder ändern |

Gib nach `/mm remind 30` den Text ein. Drücke die Eingabetaste zum Prüfen und nach Aufforderung erneut zum Speichern. Die 30 Minuten beginnen beim Speichern. Esc oder `/cancel` verwirft die Eingabe. Beim Bestätigen einer Erinnerung bleibt die Notiz erhalten.

Auto Privacy pausiert in Mobile. Der einmalige Timer und die manuelle Sperre bleiben verfügbar. Eine Größenänderung hebt die Sperre nicht auf. Mit `/matrix privacy off` entsperrst du die Ansicht. IRC-Verkehr und aktivierte Protokollierung können im Hintergrund weiterlaufen.

[Mobile · SSH](user-guide-de.md#mobile) · [Typing Effects](user-guide-de.md#menu-typing-options) · [Divider](user-guide-de.md#menu-nicklist-divider)
