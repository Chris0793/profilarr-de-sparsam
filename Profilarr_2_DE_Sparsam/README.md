# DE Sparsam – Profilarr v2 PCD

Eigenständige PCD-Datenbank für Sonarr und Radarr (Profilarr 2.x, Schema 1.1.0).

## Installation

1. Ein neues, separates Git-Repository erstellen, z. B. auf GitHub (privat oder öffentlich). Die Inhalte dieses Ordners so hochladen/committen, dass `pcd.json` und der Ordner `ops/` direkt im Wurzelverzeichnis liegen. Keine API-Schlüssel oder Zugangsdaten hochladen.
2. In Profilarr unter Databases eine weitere Datenbank verknüpfen: Git-Repository-URL eintragen, Branch `main` (falls so benannt) auswählen. Bei einem privaten GitHub-Repository ggf. einen eigenen GitHub-Token mit Lesezugriff verwenden; nur in Profilarr hinterlegen.
3. Unter Quality Profiles die Datenbank `de-sparsam` auswählen. Prüfen, dass 3 Profile und 6 Custom Formats angezeigt werden.
4. In den Synchronisations-Einstellungen der jeweiligen Radarr-/Sonarr-Instanz alle drei neuen Profile aktivieren. Vorhandene Community-Auswahlen unverändert lassen. Prüfen, dass automatische Cleanup-/Löschfunktionen keine bestehenden Profile entfernen. Bei gleichnamigen Profilen oder Formaten kann Profilarr die vorhandene Konfiguration aktualisieren.
5. Änderungen speichern und den Sync ausführen. In Sonarr/Radarr unter Settings > Profiles die Ergebnisse prüfen und anschließend die Profile den gewünschten Filmen/Serien zuweisen.

## Inhalt

| Qualitätsprofil | Auflösungen |
|---|---|
| DE - 720p Sparsam | SD bis 720p |
| DE - 1080p Sparsam | SD bis 1080p |
| DE - 4K Sparsam | SD bis 2160p |

Die höchste zulässige Auflösung wird bevorzugt; Quellen derselben Auflösungsstufe werden gruppiert, damit Custom-Format-Scores entscheiden können. WEB-DL, WEBRip, Blu-ray-Encodes, HDTV und SD/DVD sind erlaubt, Remux als Fallback geringer bewertet. CAM, TS, TC, Workprint, Screener, DVD-R, BR-DISK und Raw-HD sind deaktiviert. Zusätzliche Titelkennzeichnungen für Kinoaufnahmen werden negativ bewertet.

* Mindestscore: 9000. Deutsch erkannt oder eindeutige German-DL-Kennung +10000 (gegenseitig ausschließende Regeln), HEVC +250, AV1 -100, Remux -500, Kinoaufnahme -30000.
* Deutsch ist Pflicht. Zusätzliche deutsche/originale oder andere Tonspuren neben Deutsch sind erlaubt. Die Sprachprüfung beruht auf den Angaben des Indexers/Release-Titels und der Erkennung durch Sonarr/Radarr, nicht auf einer Vorab-Analyse der tatsächlichen Audiodatei. Falsch beschriftete Releases können nicht zuverlässig erkannt werden.
* Automatische Upgrades aus; keine Änderungen an globalen Größenlimits, Naming, Delay oder Media Management.
* Die SQL-Konfiguration wurde mit dem veröffentlichten Schema 1.1.0 in SQLite getestet (alle Qualitätszuordnungen, Fremdschlüssel, Scoring). Ein Live-Import in deine Instanzen wurde nicht getestet. In einzelnen Profilarr-/Sonarr-Versionen wurden Probleme beim Sync von Qualitätsgruppen gemeldet (Profilarr Issue #916). Bei HTTP 400 zuerst Sync-Log prüfen.

Schema-Abhängigkeit: https://github.com/Dictionarry-Hub/schema (Version 1.1.0). Das Repository enthält nur die eigene Konfiguration; Profilarr lädt das Schema als Abhängigkeit.
