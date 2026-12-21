# Sunflower Persons

Sunflower Persons ist ein WordPress-Plugin von [verdigado eG](https://verdigado.com), mit dem Du Personen und Teams auf Deiner Website vorstellst, z.B. Vorstand, Fraktion, Kandidierende oder Mitarbeiter\*innen. Es ist auf die Themes [Sunflower](https://sunflower-theme.de/demo22/) und [Sunflower 26](https://sunflower-theme.de/) abgestimmt.

## Was das Plugin kann

* **Personen verwalten:** Im Backend gibt es den Bereich **Personen**. Jede Person ist ein eigener Eintrag mit Name, Profilbild, Biographie, Kontaktdaten, Amt, Mandat, Wahlkreis, Social-Media-Profilen und Büros.
* **Gruppen:** Personen lassen sich in Gruppen zusammenfassen, z.B. "Vorstand" oder "Kreistagsfraktion". Zusätzlich kannst Du Schlagwörter vergeben.
* **Personen-Seite:** Jede Person hat eine eigene Seite unter `/person/name` mit Kontaktdaten, Büros und den neuesten Beiträgen, die mit der Person verbunden sind. Die Seite lässt sich pro Person abschalten.
* **Block "Person(en)":** Zeigt eine einzelne Person oder eine Liste von Personen als Liste, Raster oder Carousel an.
* **Verbundene Personen:** Beiträge können mit Personen verbunden werden. Die Personen erscheinen dann unter dem Beitrag, der Beitrag auf der Personen-Seite.

## Voraussetzungen

* WordPress 6.8 oder neuer
* PHP 8.2 oder neuer
* Theme Sunflower oder Sunflower 26 (andere Themes funktionieren grundsätzlich, die Darstellung ist aber auf Sunflower abgestimmt)

## Dokumentation

* [Redaktion](redaktion.md): Personen anlegen, Gruppen, Block "Person(en)", Personen mit Beiträgen verbinden
* [Entwicklung](entwicklung.md): Datenmodell, Templates, Hooks, Build, Übersetzungen, Updates und Release

## Installation

1. Lade das ZIP der aktuellen Version von [github.com/verdigado/sunflower-persons/releases/latest](https://github.com/verdigado/sunflower-persons/releases/latest) herunter. Nimm die Datei `sunflower-persons-vX.Y.Z.zip` unter *Assets*, nicht den *Source code*.
2. Gehe in WordPress auf `Plugins -> Neues Plugin hinzufügen -> Plugin hochladen`, wähle das ZIP aus und aktiviere das Plugin.

Updates kommen danach automatisch über WordPress, wie beim Sunflower-Theme. Damit sie ohne Dein Zutun eingespielt werden, aktiviere unter `Plugins` beim Plugin *Automatische Aktualisierungen aktivieren*.
