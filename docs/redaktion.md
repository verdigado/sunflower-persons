# Redaktion

Diese Seite beschreibt, wie Du Personen pflegst und auf Deiner Website anzeigst.

## Personen anlegen

Unter `Personen -> Neue Person anlegen` legst Du eine Person an.

* **Titel:** Der Name der Person, so wie er angezeigt werden soll, z.B. "Eloise Beispiel".
* **Inhalt:** Die Biographie bzw. der Vorstellungstext. Hier kannst Du alle Blöcke wie in einem Beitrag verwenden.
* **Beitragsbild:** Wird groß auf der Personen-Seite angezeigt.
* **Auszug** und **Schlagwörter** funktionieren wie bei Beiträgen.

### Details zur Person

Unter dem Inhalt findest Du den Bereich **Details zur Person**:

| Feld | Wofür |
|---|---|
| Sortiername | Bestimmt die alphabetische Reihenfolge in Listen, z.B. der Nachname. **Bitte immer ausfüllen.** Personen ohne Sortiername erscheinen sonst unter Umständen nicht im Block "Person(en)". |
| Telefon | Wird auf der Personen-Seite und optional im Block angezeigt. |
| Mobiltelefon | Wird nur auf der Personen-Seite angezeigt. |
| E-Mail | Wird als Link angezeigt. Auf der Personen-Seite wird die Adresse gegen Spam-Bots verschleiert. |
| Webseite | Vollständige Adresse mit `https://`. |
| Social Media | Eine Zeile pro Profil, siehe unten. |
| Profilbild | Das Bild für den Block "Person(en)" und für verbundene Personen unter Beiträgen. Ohne Profilbild wird eine Platzhalter-Illustration angezeigt. |
| Personen Einzelseite deaktivieren | Schaltet die eigene Seite der Person ab, siehe unten. |
| Amt | z.B. "Bürgermeisterin" |
| Mandat / Position | z.B. "Mitglied des Landtags" oder "Sprecherin des Kreisverbands" |
| Wahlkreis, Beruf, Geburtsjahr | Werden auf der Personen-Seite unter Amt und Mandat aufgelistet. |
| Statement | Ein kurzes Zitat, das auf der Personen-Seite hervorgehoben wird. |

> [!NOTE]
> **Beitragsbild und Profilbild:** Das **Beitragsbild** erscheint nur oben auf der eigenen Seite der Person. In Listen, im Carousel und unter Beiträgen wird immer das **Profilbild** verwendet. Am besten nimmst Du für das Profilbild ein quadratisches Portrait.

#### Social-Media-Profile

Jede Zeile hat das Format `Icon;Bezeichnung;URL`, z.B.:

```
fab fa-instagram;Instagram;https://www.instagram.com/beispiel
fab fa-mastodon;Mastodon;https://gruene.social/@beispiel
fab fa-bluesky;Bluesky;https://bsky.app/profile/beispiel.bsky.social
```

* **Icon:** Die CSS-Klasse eines [Font-Awesome-Icons](https://fontawesome.com/search?ic=brands), wie bei den Social-Media-Profilen des Sunflower-Themes.
* **Bezeichnung:** Erscheint als Tooltip und wird von Screenreadern vorgelesen.
* **URL:** Die vollständige Adresse des Profils mit `https://`.

Zeilen ohne URL werden ignoriert.

### Büros und Mitarbeiter\*innen

Im Bereich **Büros und Mitarbeiter\*innen** kannst Du beliebig viele Büros hinzufügen, z.B. Wahlkreisbüro und Landtagsbüro. Pro Büro gibt es Bezeichnung, Straße und Hausnummer, PLZ und Ort, Öffnungszeiten, Telefon und E-Mail.

Unter **Mitarbeiter\*innen** wählst Du andere Personen-Einträge aus. Sie erscheinen auf der Personen-Seite beim jeweiligen Büro, mit Link auf ihre eigene Seite.

## Gruppen

Unter `Personen -> Gruppen` legst Du Gruppen an, z.B. "Vorstand", "Fraktion" oder "Kandidierende". Gruppen können verschachtelt sein. Eine Person kann mehreren Gruppen angehören.

Gruppen haben keine eigene öffentliche Seite. Sie dienen nur dazu, im Block "Person(en)" eine Auswahl von Personen anzuzeigen.

## Die Personen-Seite

Jede Person hat eine eigene Seite unter `https://example.org/person/name-der-person/`. Sie zeigt:

* Beitragsbild, Amt und Mandat, Wahlkreis, Beruf, Geburtsjahr und Statement,
* den Inhalt (Biographie),
* in einer Seitenspalte die Kontaktdaten, Social-Media-Profile und Büros mit Mitarbeiter\*innen,
* darunter die **neuesten Beiträge**, die mit der Person verbunden sind, fünf pro Seite mit Blätterfunktion.

### Personen-Seite abschalten

Manche Personen sollen nur in einer Liste erscheinen, aber keine eigene Seite haben, z.B. Mitarbeiter\*innen. Setze dafür in den Details den Haken **Personen Einzelseite deaktivieren**. Dann

* liefert die Adresse der Person eine "Seite nicht gefunden"-Meldung (404),
* sind Name und Bild im Block "Person(en)" nicht mehr verlinkt,
* wird die Seite aus der XML-Sitemap entfernt (WordPress und Yoast SEO),
* sind die Daten der Person nicht mehr öffentlich über die REST-API abrufbar.

## Block "Person(en)"

Mit dem Block **Person(en)** zeigst Du Personen auf einer Seite oder in einem Beitrag an. Füge ihn im Editor über das `+` ein und suche nach "Person".

### Eine Person oder eine Liste

In der Seitenleiste unter **Einstellungen** wählst Du bei **Wähle Person**:

* **Zeige alle Personen:** Der Block zeigt eine Liste. Mit **Gruppen** und **Schlagwörter** schränkst Du die Liste ein. Ohne Auswahl erscheinen alle Personen.
* **eine bestimmte Person:** Der Block zeigt diese eine Person mit Bild, Kontaktdaten und Biographie.

### Ansicht

Bei einer Liste wählst Du die Ansicht in der Werkzeugleiste über dem Block:

* **Liste:** Personen untereinander
* **Raster:** Personen als Kacheln nebeneinander
* **Carousel:** Personen in einem Filmstreifen, der durchgeblättert werden kann

### Anzeige-Optionen

| Option | Wirkung |
|---|---|
| Bild-Gestaltung | Profilbild rund oder quadratisch |
| Reihenfolge | Alphabetisch nach Sortiername (A–Z oder Z–A) oder zufällig |
| Zeige Telefon-Nummer | Telefonnummer anzeigen |
| Telefon-Nummer klickbar machen | Telefonnummer als `tel:`-Link, z.B. für Smartphones |
| Zeige Amt | Amt anzeigen (nicht im Carousel) |
| Zeige Mandat / Position | Mandat anzeigen (nicht im Carousel) |
| Zeige Gruppen-Filter Buttons | Über der Liste erscheint für jede im Block ausgewählte Gruppe ein Button, mit dem Besucher\*innen nach Gruppe filtern. Beim Laden ist der erste Button aktiv, es werden also zunächst nur die Personen der ersten Gruppe angezeigt. Einen Button "Alle" gibt es nicht. |

Zusätzlich im **Carousel**:

| Option | Wirkung |
|---|---|
| Anzahl der Personen | Wie viele Personen gleichzeitig zu sehen sind (1–10) |
| Zeige Navigations-Buttons | Vor- und Zurück-Buttons. Dann werden alle passenden Personen geladen und können durchgeblättert werden. |
| Automatisches Weiterblättern | Das Carousel blättert von selbst weiter. |
| Sekunden bis zum Weiterblättern | Zeit zwischen zwei Schritten (1–10 Sekunden) |
| Start mit Position | Ob das Carousel am Anfang, in der Mitte oder an zufälliger Stelle beginnt |

## Personen mit Beiträgen verbinden

Du kannst Beiträge mit einer oder mehreren Personen verbinden, z.B. eine Pressemitteilung mit der zitierten Abgeordneten. Dann

* erscheinen die Personen mit Bild, Amt und Mandat **unter dem Beitrag**,
* erscheint der Beitrag auf der **Personen-Seite** unter "Neueste Beiträge".

Es gibt drei Wege, Personen zu verbinden:

1. **Im Editor:** In der Seitenleiste des Beitrags gibt es den Bereich **Verbundene Personen**. Tippe den Namen ein und wähle die Person aus der Vorschlagsliste.
2. **Schnellbearbeitung:** In der Beitragsübersicht unter `Beiträge -> Alle Beiträge` zeigt die Spalte **Verbundene Personen** die zugeordneten Personen. Über *QuickEdit* kannst Du sie per Checkbox ändern.
3. **Mehrfachbearbeitung:** Markiere mehrere Beiträge und wähle `Bearbeiten` aus den Mehrfachaktionen. Personen, die allen markierten Beiträgen zugeordnet sind, sind angehakt. Personen, die nur einem Teil zugeordnet sind, werden mit einem Strich angezeigt. Geändert wird nur, was Du anklickst: Hakst Du eine Person an, wird sie allen markierten Beiträgen hinzugefügt. Entfernst Du den Haken, wird sie bei allen entfernt. Alle anderen Zuordnungen bleiben unverändert.

> [!NOTE]
> **Theme-Unterstützung:** Die Anzeige der Personen unter dem Beitrag nutzt eine Schnittstelle der Themes Sunflower und Sunflower 26. Mit anderen Themes erscheinen die Personen dort nicht.
