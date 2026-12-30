# SAP QM Lieferanten-Cockpit

Webanwendung für SAP QM: die Qualität je Lieferant: Prüflose, Rückweisungen, Reklamationen und Qualitätsinfosätze. Sie läuft direkt in SAP, liest live aus den Tabellen und ändert nichts.

## Stand

- Weboberfläche und ABAP-Objekte sind fertig und gegen Beispieldaten geprüft (Demo-Server, siehe unten).
- **In SAP installiert** (S/4HANA 2023, Paket `$TMP`, Transaktion `ZQM_LIEF`) und am 30.12.2026 gegen echte Daten geöffnet.
- Gelaufen: Übersicht, Einzelansicht eines Lieferanten und Qualitätsinfosätze, ohne Fehlermeldung.
- Noch nicht bestätigt: Rückweisequote und Qualitätskennzahl (im Testsystem lag kein Prüflos mit Verwendungsentscheid im Zeitraum) und offene Reklamationen (es gab keine).

## Ansichten

- **Lieferanten:** Kennzahlen und Vergleich aller Lieferanten: Prüflose, Rückweisungen, Rückweisequote, Qualitätskennzahl, Reklamationen, Stand der Qualitätsinfosätze.
- **Lieferant im Detail:** Prüflose je Monat, Rückweisungen je Material, neueste Prüflose, offene Reklamationen, Qualitätsinfosätze.
- **Qualitätsinfosätze:** alle Freigaben mit Stand (gültig, läuft ab, abgelaufen, gesperrt).

## Aufbau

| Ordner | Inhalt |
|---|---|
| `abap/src/` | ABAP-Objekte im abapGit-Format: Dienstklasse `ZCL_QM_LIEF_API`, Seitenklasse `ZCL_QM_LIEF_UI` (erzeugt), Programm und Transaktion `ZQM_LIEF` |
| `web/index.html` | Die Weboberfläche in einer Datei |
| `web/werkzeuge/` | Demo-Server mit Beispieldaten und der Erzeuger der Seitenklasse |

Gelesen werden nur diese Tabellen: `QALS`, `QAVE`, `QMEL`, `TQ80`, `QINF`, `LFA1`, `MAKT`. Je Tabelle prüft der Dienst die Anzeigeberechtigung wie SE16.

## Installieren in SAP

1. Klassen `ZCL_QM_LIEF_UI` und `ZCL_QM_LIEF_API` sowie Programm `ZQM_LIEF` anlegen (abapGit oder von Hand aus `abap/src/`) und aktivieren.
2. In SICF unter `/default_host/sap/bc/` den Dienst `zqm_lief` anlegen, als Handler `ZCL_QM_LIEF_API` eintragen und den Dienst aktivieren.
3. In SE93 die Transaktion `ZQM_LIEF` zum Programm `ZQM_LIEF` anlegen.
4. Transaktion `ZQM_LIEF` starten.

## Ohne SAP ausprobieren

```
cd web
node werkzeuge/demo-server.mjs
```

Danach http://localhost:8090/ öffnen. Der Demo-Server liefert dieselbe Seite mit erfundenen Beispieldaten.

Nach jeder Änderung an `web/index.html`: `node werkzeuge/abap-seite-erzeugen.mjs` ausführen und die Klasse `ZCL_QM_LIEF_UI` in SAP neu aktivieren.

## Wie gerechnet wird

- Rückweisequote = Prüflose mit Verwendungsentscheid „Rückweisung“ geteilt durch alle Prüflose mit Entscheid zum ganzen Los (QAVE-KZART = L).
- Die Qualitätskennzahl (QAVE-QKENNZAHL) wird getrennt gelesen. Ist sie im System nicht gepflegt oder nicht summierbar, bleibt die Spalte leer.
- Reklamationen sind Qualitätsmeldungen mit Lieferant (QMEL-LIFNUM), unabhängig von der Meldungsart.
