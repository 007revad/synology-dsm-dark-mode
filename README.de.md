<h1 align="center">Dark Mode für DSM</h1>

<p align="center"><img src="assets/icon.svg" width="128" alt="Logo von Dark Mode für DSM"></p>

<p align="center">
  <a href="README.md">English version</a>
</p>

Ein echtes dunkles Design für den Desktop von Synology DSM 7 (und DSM 6.2.4),
ausgeliefert als normales DSM-Paket (ohne Root, ohne Änderungen an
Systemdateien, übersteht DSM-Updates).

> **Bitte weiterhin als Beta ansehen.** Das Paket-Zentrum bietet es als normales
> Paket an, damit alle es finden, es braucht aber noch Tests mit mehr
> DSM-Versionen auf echten Geräten. Wenn etwas nicht stimmt, bitte **Protokoll
> anzeigen** im Taskleisten-Menü benutzen und es
> [melden](https://github.com/SoulInfernoDE/synology-dsm-dark-mode/issues). Auch
> Rückmeldungen, dass es auf einem Modell läuft, sind willkommen.

- **Der ganze Desktop:** Anmeldeseite, Taskleiste, Widgets, Systemsteuerung,
  Paket-Zentrum, File Station, Speicher-Manager, Ressourcen-Monitor mit seinen
  Diagrammen, DSM-Hilfe und die übrigen integrierten Apps.
- **Automatisch, Hell oder Dunkel**, für jeden Benutzer im Menü in der Taskleiste
  wählbar. Automatisch folgt dem Dunkelmodus des Betriebssystems.
- **Passend zu Ihrem DSM:** Das NAS erstellt das Design aus den Stilen von DSM
  selbst und erneuert es nach Updates von DSM und seinen Paketen.
- **Anpassbar:** ein Rahmen um Fenster in einer Farbe Ihrer Wahl und vier
  Varianten für die grauen Knöpfe (DSM 7).
- **Schonend für das NAS:** Im Hintergrund läuft nichts, die Festplatten können
  also schlafen. Das helle Design bleibt genau, wie es ist.

![Systemsteuerung und Widgets im dunklen Design](docs/screenshots/desktop-de.png)

| Ressourcen-Monitor | Darstellungsmenü in der Taskleiste |
| --- | --- |
| ![Ressourcen-Monitor im dunklen Design](docs/screenshots/resource-monitor-de.png) | ![Darstellungsmenü mit Automatisch, Hell und Dunkel, dem Fensterrahmen und dem Aussehen der Knöpfe](docs/screenshots/appearance-menu-de.png) |

## Installation

| Paketquelle | DSM | Neue Versionen |
| --- | --- | --- |
| [Releases auf GitHub](https://github.com/SoulInfernoDE/synology-dsm-dark-mode/releases/latest) | 7.0 oder neuer, 6.2.4 | zuerst |
| [Paketquelle von 007revad](https://github.com/007revad/Synology_package_source) | 7.0 oder neuer, 6.2.4 | kurz nach GitHub, mit Updates im Paket-Zentrum |
| [SynoCommunity](https://synocommunity.com/package/dsm-dark-mode) | 7.2 oder neuer | später, nach einer Prüfung, mit Updates im Paket-Zentrum |

- **Von GitHub:** die `.spk`-Datei herunterladen und über **Paket-Zentrum >
  Manuelle Installation** installieren: `DarkMode-<Version>-noarch.spk` für DSM 7,
  `DarkMode-<Version>-dsm6-noarch.spk` für DSM 6.2.4.
- **Aus einer Paketquelle:** sie unter **Paket-Zentrum > Einstellungen >
  Paketquellen** hinzufügen. „Dark Mode for DSM“ erscheint dann unter
  **Community**.

GitHub und SynoCommunity bieten zwei Pakete mit gleichem Namen an, und DSM
erlaubt immer nur eines davon. Vor einem Wechsel also das vorhandene
deinstallieren.

Nach der Installation DSM im Browser neu laden. Das NAS erstellt nun das Design,
auf kleinen Modellen dauert das einige Minuten; eine Benachrichtigung zeigt den
Fortschritt, danach wird DSM von selbst dunkel. Die Einstellungen stecken hinter
dem halb gefüllten Kreis in der Taskleiste.

**Auch nach einem Update DSM einmal neu laden (F5).** Eine Seite, die beim Update offen
war, behält das alte Skript: Fenster anderer Pakete können zum Beispiel bis dahin hell
bleiben.

<details>
<summary><b>DSM 6.2.4: dem Herausgeber einmal vertrauen</b></summary>

DSM 6 installiert ab Werk nur signierte Pakete. Das Paket ist signiert:

1. [`signing-key.asc`](docs/signing-key.asc) herunterladen (liegt auch jedem
   Release bei; Fingerabdruck
   `0CFD 9BBC 9174 BE77 8098  0AD6 9857 735D F970 DC25`).
2. Die Datei unter **Paket-Zentrum > Einstellungen > Zertifikat** importieren.
3. Unter **Paket-Zentrum > Einstellungen > Allgemein** die Vertrauensstufe
   *Synology Inc. und vertrauenswürdige Herausgeber* beibehalten.

Nach einer Neuinstallation wird der größte Teil des Designs erst erstellt, wenn
sich zum ersten Mal ein Administrator anmeldet. Bis dahin ist nur ein Teil des
Desktops dunkel.
</details>

## Wenn etwas nicht klappt

- **DSM bleibt hell?** Die Seite einmal neu laden und im Menü in der Taskleiste
  nachsehen: Dort steht, ob das Design noch erstellt wird.
- **Ein Problem melden:** unten in diesem Menü **Protokoll anzeigen** öffnen (nur
  für Administratoren), auf **Kopieren** klicken und den Text in eine
  [neue Meldung](https://github.com/SoulInfernoDE/synology-dsm-dark-mode/issues/new)
  einfügen, wenn möglich mit einem Bild. Das Protokoll nennt DSM-Version und
  Modell; von selbst wird nichts verschickt.

Nicht alles kann dunkel werden:

- Seiten von Synology Drive, Calendar und Contacts, die nicht vom DSM-Desktop aus
  geöffnet wurden, Dokumente von Synology Office und die Anmeldeseiten von Apps
  brauchen den Zusatz weiter unten.
- Hilfeartikel und das Formular des Support-Centers kommen von Synologys Servern.
  Ihre Farben werden nur umgekehrt, Bilder darin sehen daher wie Negative aus.
- Pakete anderer Entwickler, die in ihrem Fenster eine eigene Seite zeigen, zum Beispiel
  Syno Toolbox, Drive Info oder synOCR, werden im Browser umgefärbt. Bilder und
  Diagramme darin behalten ihre Farben.
- „Dunkel“ bei hellem Betriebssystem kann beim Laden kurz das helle Design zeigen.

## Web-Apps: Drive, Office, Calendar, Contacts

Diese Apps öffnen sich auf einer eigenen Seite, auf der DSM kein anderes Paket lädt. Ab
1.0.16 sind **Drive, Calendar und Contacts dunkel, wenn man sie vom DSM-Desktop aus
öffnet**, unter DSM 6.2.4, 7.1.1 und 7.4.1 und ohne weitere Installation.

Was der Desktop nicht erreicht, übernimmt der kleine Zusatz `DarkModeWebApps`:

| | Dark Mode for DSM | mit Zusatz |
| --- | --- | --- |
| Drive, Calendar, Contacts, aus DSM geöffnet | ja | ja |
| direkt aufgerufen, zum Beispiel Lesezeichen oder `/drive` | nein | ja |
| Dokumente von Synology Office | nein | ja |
| Anmeldeseiten dieser Apps sowie von Photos und Chat | nein | ja, nicht unter DSM 6 |

- **DSM 7.2 oder neuer:** `DarkModeWebApps-<Version>-noarch.spk`, geprüft mit 7.4.1; 7.2
  und 7.3 sind ungetestet. **DSM 6.2.4:** `DarkModeWebApps-<Version>-dsm6-noarch.spk`.
  DSM 7.0 und 7.1 nehmen den Zusatz nicht an.
- **Neu laden** lässt eine Seite ohne Zusatz dunkel, solange der DSM-Desktop noch offen ist.
- **Office:** Menüs und Symbolleisten werden dunkel, das Papier der Dokumente bleibt
  weiß.
- **Note Station** ist in ihrem Fenster auf dem Desktop dunkel, samt Text der Notizen. Das
  betrifft nur die Anzeige, gespeichert werden Notizen wie bisher. Direkt aufgerufen gilt Ihre Wahl von Hell oder Dunkel mit dem Zusatz.
- **Synology Chat und Photos** haben ein eigenes dunkles Design; in Chat wählt man es in
  den Einstellungen der App.
- Eine App mit eigenem Port, eigener Domain oder eigenem Namen im **Anmeldeportal**
  bleibt hell; die Standardnamen wie `/drive` funktionieren, unter DSM 6 nur auf DSMs
  eigenen Ports. Seiten hinter einem Freigabe-Link bleiben ebenfalls hell.
- Symbole einer App können fehlen, bis ein Administrator diese App einmal geöffnet hat:
  Dann erzeugt das NAS sie.

**Warum ein zweites Paket?** Der Rest lässt sich nur mit einer Regel für DSMs Webserver
erreichen, die DSM ergänzt, solange der Zusatz läuft.

- DSM 7.1.1 lehnt Pakete mit so einer Regel ab, wenn Synology sie nicht signiert hat. Im
  Hauptpaket würde sie dort jedes Update verhindern.
- DSM prüft vor dem Start eines solchen Pakets die ganze Webserver-Konfiguration. Findet
  es ein Problem, bleibt nur der Zusatz aus, und der Desktop bleibt dunkel.
- Viele brauchen die Regel gar nicht.

## Geräte

Auf diesen Geräten läuft es laut Rückmeldungen von Nutzern:

| DSM | Geräte |
| --- | --- |
| 7.4.1 | DS116, DS118, DS216j, DS218, DS218j, DS224+, DS916+, DS920+ |
| 7.3.2 | DS423+ oder DS220+ (die Rückmeldung nannte nicht, welches) |
| 7.2.2 | DS918+ |
| 7.1.1 | DS215+, DS415+ |

In Virtual DSM wurde es außerdem mit 7.4.1, 7.2.2, 7.1.1 und 6.2.4 getestet. Ihr
Modell fehlt?
[Schreiben Sie uns](https://github.com/SoulInfernoDE/synology-dsm-dark-mode/issues/new)
Modell und DSM-Version, auch wenn alles in Ordnung ist.

## Mehr

- [Funktionsweise](docs/how-it-works.de.md): wie das Design entsteht und warum es
  Updates übersteht
- [Tests](docs/testing.de.md): was mit welcher Version geprüft wurde
- [Entwicklung](docs/development.de.md): Paket bauen, Dateien, Tests

## Lizenz

GPL-3.0, siehe [LICENSE](LICENSE).
