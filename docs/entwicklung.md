# Entwicklung

Diese Seite richtet sich an Entwickler\*innen, die am Plugin arbeiten oder es in ein Theme integrieren.

## Aufbau

```
sunflower-persons.php        Plugin-Header, Block-Registrierung, Abfragen, Update-Check, Frontend-Assets
inc/cpt-person.php           Post Type, Taxonomie, Sitemaps, verbundene Personen, Quick/Bulk Edit, REST, Rewrites
inc/meta-details.php         Metabox "Details zur Person" und deren Meta-Felder
inc/meta-offices.php         Metabox "Büros und Mitarbeiter*innen" und Meta-Feld person_offices
src/person/                  Block "Person(en)" (block.json, edit.js, render.php, Frontend-JS, SCSS)
src/editor-details/          React-App der Metabox "Details zur Person"
src/editor-offices/          React-App der Metabox "Büros und Mitarbeiter*innen"
src/editor-plugin/           Editor-Panel "Verbundene Personen" bei Beiträgen
templates/                   Single-Template für Personen
template-parts/              Inhalt der Personen-Seite, verwandte Beiträge/Personen, Block-Layouts
assets/                      CSS (aus sass/ kompiliert), JS für Quick Edit und Personen-Seite, Platzhalterbild
sass/                        SCSS für das Frontend, sass/sunflower26/ für Sunflower 26
languages/                   Übersetzungen (PHP: .po/.mo, JS: .json)
```

Die Verzeichnisse unter `src/` werden von `wp-scripts build` nach `build/` übersetzt. `editor-details`, `editor-offices` und `editor-plugin` sind keine Blöcke. Sie haben nur eine `block.json`, damit `wp-scripts` sie ohne eigene Webpack-Konfiguration mitbaut.

## Datenmodell

### Post Type `sunflower_person`

| Eigenschaft | Wert |
|---|---|
| Slug / Permalink | `/person/<name>/`, Pagination `/person/<name>/page/<n>/` |
| Archiv | keins |
| REST | `/wp/v2/sunflower_person` |
| Unterstützt | title, editor, revisions, custom-fields, thumbnail, excerpt |
| Taxonomien | `sunflower_group`, `post_tag` |

### Taxonomie `sunflower_group`

Hierarchisch, nicht öffentlich (keine Archivseiten), in REST und Editor verfügbar. Sie ist aus den XML-Sitemaps von WordPress und Yoast SEO ausgeschlossen.

### Meta-Felder der Person

Alle Felder sind `single` und über die REST-API verfügbar.

| Meta-Key | Typ | Inhalt |
|---|---|---|
| `person_sortname` | string | Sortierschlüssel für Listen |
| `person_phone` | string | Telefon |
| `person_mobilephone` | string | Mobiltelefon |
| `person_email` | string | E-Mail |
| `person_website` | string | Website-URL |
| `person_socialmedia` | string | Social-Media-Profile, eine Zeile pro Profil im Format `icon-klasse;Bezeichnung;URL` |
| `person_photo_id` | number | Attachment-ID des Profilbilds |
| `person_hide_single` | boolean | Personen-Seite abschalten |
| `person_govoffice` | string | Amt |
| `person_mandate` | string | Mandat / Position |
| `person_constituency` | string | Wahlkreis |
| `person_occupation` | string | Beruf |
| `person_yearofbirth` | string | Geburtsjahr |
| `person_statement` | string | Statement / Zitat |
| `person_offices` | array of object | Büros, je `label`, `street`, `city`, `opening_hours`, `phone`, `email`, `employees` (Array von Personen-IDs) |

> [!NOTE]
> **Registrierung nur für REST:** Die Meta-Felder werden in `rest_api_init` registriert, nicht in `init`. Im Frontend ist das egal, weil die Werte über `get_post_meta()` gelesen werden.

### Meta-Feld an Beiträgen

| Meta-Key | Post Type | Typ | Inhalt |
|---|---|---|---|
| `sunflower_connected_persons` | `post` | array of integer | IDs der verbundenen Personen |

Die verwandten Beiträge auf der Personen-Seite werden über eine `LIKE`-Abfrage auf das serialisierte Array gefunden (`template-parts/related-posts.php`).

## Block `sunflower-persons/person`

Dynamischer Block, gerendert in `src/person/render.php`.

| Attribut | Typ | Standard | Bedeutung |
|---|---|---|---|
| `personId` | number | `0` | `0` = Liste, sonst ID der einzelnen Person |
| `groups` | array | `[]` | Gruppen-Slugs für die Liste |
| `tags` | array | `[]` | Schlagwort-Slugs für die Liste |
| `blockLayout` | string | `grid` | `list`, `grid` oder `carousel` |
| `showFilterButtons` | boolean | `false` | Filter-Buttons für die ausgewählten Gruppen |
| `displayOrder` | string | `asc` | `asc`, `desc` oder `random` |
| `limit` | number | `5` | sichtbare Personen im Carousel |
| `showNavButtons` | boolean | `false` | Vor/Zurück im Carousel, lädt dann alle Personen |
| `slideAutoplay` | boolean | `true` | Autoplay im Carousel |
| `autoplayTimer` | number | `4` | Sekunden zwischen zwei Schritten |
| `slideStart` | string | `start` | `start`, `center` oder `random` |
| `imageStyle` | string | `square` | `square` oder `round` |
| `displayPhone` | boolean | `true` | Telefon anzeigen |
| `displayPhoneClickable` | boolean | `true` | Telefon als `tel:`-Link |
| `displayGovOffice` | boolean | `false` | Amt anzeigen |
| `displayMandate` | boolean | `true` | Mandat anzeigen |
| `displayBio` | boolean | `true` | Biographie in der Einzelansicht |

Die Liste wird mit `sunflower_persons_get_all_persons()` abgefragt. Sortiert wird nach `person_sortname` und danach nach Titel. Weil die Abfrage `meta_key` setzt, fehlen Personen in der Liste, die gar keinen Eintrag `person_sortname` haben.

Pro Person in der Liste wird `template-parts/persons/<layout>/item.php` geladen, umrahmt von `wrapper-open.php` und `wrapper-close.php`. Die Templates bekommen ihre Daten über `$args`.

## Templates

### Personen-Seite

Der Filter `single_template` lädt für `sunflower_person` das Template `templates/single-sunflower_person.php` des Plugins. Es bindet ein:

* `template-parts/content-sunflower_person.php`: Kopf, Details, Kontakt-Spalte, Büros und Inhalt
* `template-parts/related-posts.php`: verbundene Beiträge, 5 pro Seite mit Pagination

`assets/js/single-person.js` verschiebt ab 768 px Breite den Inhalt (`#person-content`) in die Hauptspalte (`#person-main`), damit er neben der Kontakt-Spalte steht.

Die Seitenleiste des Themes (`get_sidebar()`) wird nur geladen, wenn das Theme oder Child-Theme eine `sidebar.php` mitbringt. Sonst würde WordPress auf die veraltete `wp-includes/theme-compat/sidebar.php` zurückgreifen.

### Im Theme überschreiben

Bringt das aktive Theme oder Child-Theme eine Datei `template-parts/content-sunflower_person.php` mit, verwendet das Plugin sein eigenes Single-Template **nicht**. Dann rendert das Theme die Personen-Seite über seine `single.php`, und die `single.php` von Sunflower lädt `template-parts/content-sunflower_person.php` über `get_template_part()`.

Die Layout-Templates des Blocks (`template-parts/persons/…`) lassen sich derzeit nicht im Theme überschreiben.

### Verbundene Personen unter Beiträgen

`template-parts/related-persons-posts.php` wird über die Action `sunflower_content_before_footer` ausgegeben. Diese Action stellen die Themes Sunflower und Sunflower 26 in `template-parts/content.php` bereit. Andere Themes können sie selbst aufrufen:

```php
do_action( 'sunflower_content_before_footer', get_post() );
```

## Styles und Skripte

* `assets/css/sunflower-persons.css` wird immer geladen.
* `assets/css/sunflower26-persons.css` wird zusätzlich geladen, wenn Sunflower 26 aktiv ist, auch als Parent-Theme eines Child-Themes.
* Die Icons (`fa-solid …`, `fab …`) kommen aus dem Font Awesome des Sunflower-Themes, das Plugin bringt keine eigenen Icons mit.

## Hooks und Filter

Das Plugin klinkt sich in folgende WordPress-Hooks ein:

| Hook | Zweck |
|---|---|
| `single_template` | eigenes Single-Template für Personen |
| `template_redirect` | 404 für Personen mit `person_hide_single` |
| `rest_request_before_callbacks` | 404 für `GET /wp/v2/sunflower_person/<id>` bei `person_hide_single` (außer `context=edit`) |
| `wp_sitemaps_taxonomies`, `wp_sitemaps_posts_entry` | Gruppen und abgeschaltete Personen-Seiten aus der WordPress-Sitemap |
| `wpseo_sitemap_exclude_taxonomy`, `wpseo_sitemap_entry` | dasselbe für Yoast SEO |
| `manage_post_posts_columns`, `quick_edit_custom_box`, `bulk_edit_custom_box`, `save_post`, `wp_ajax_sunflower_bulk_edit_persons` | Spalte, Quick Edit und Bulk Edit für verbundene Personen |
| `sunflower_content_before_footer` | verbundene Personen unter Beiträgen (Action der Sunflower-Themes) |
| `update_plugins_sunflower-theme.de` | Update-Check über den eigenen Update-Server |

Hilfsfunktionen, die auch Themes nutzen können:

* `sunflower_persons_get_all_persons( $group_slugs, $tag_slugs, $display_options )`: `WP_Query` mit Personen
* `sunflower_persons_get_all_person_groups( $post )`: HTML mit den Gruppen einer Person
* `sunflower_persons_get_social_media_profiles( $post_id )`: Array mit HTML-Links der Social-Media-Profile

## Updates

Das Plugin wird nicht über wordpress.org verteilt. Der Plugin-Header enthält

```
Update URI: https://sunflower-theme.de/updateserver/sunflower-persons/
```

Über den Filter `update_plugins_sunflower-theme.de` fragt WordPress dort nach einer neuen Version. Der Update-Server antwortet mit JSON (`new_version`, `package`, `slug`). Die Dateien dafür (`sunflower-persons-vX.Y.Z.zip`, `version.txt`, `changelog.html`) legt der Release-Workflow ab.

## Lokale Entwicklung

Das Plugin wird typischerweise im DDEV-Projekt `ddev-sunflower` unter `public/wp-content/plugins/sunflower-persons/` entwickelt.

```sh
npm install          # JS-Abhängigkeiten
composer install     # PHPCS und weitere PHP-Tools

npm run build        # Blöcke und Editor-Plugins bauen (src/ -> build/)
npm run start        # dasselbe im Watch-Modus

npm run compile:css  # SCSS -> assets/css/ (mit Stylelint-Fix)
npm run watch        # SCSS im Watch-Modus

npm run lint:js      # ESLint
npm run lint:scss    # Stylelint
composer lint:wpcs   # PHPCS (WordPress Coding Standards)
composer lint:php    # PHP-Syntaxprüfung

npm run bundle       # ZIP erstellen (../sunflower-persons.zip)
```

Die kompilierten CSS-Dateien unter `assets/css/` sind eingecheckt und werden beim Release nicht neu gebaut. Nach Änderungen an `sass/` also `npm run compile:css` ausführen und das Ergebnis mit committen.

## Übersetzungen

Es gibt zwei Textdomains:

* `sunflower-persons`: PHP-Code und die Metaboxen
* `sunflower-persons-person`: Block "Person(en)" und Editor-Panel "Verbundene Personen"

POT-Dateien und JSON-Übersetzungen für JavaScript erzeugst Du mit WP-CLI:

```sh
composer make-pot
```

Danach die `.po`-Dateien in `languages/` aktualisieren (z.B. mit Poedit), die `.mo`-Dateien erzeugen und `wp i18n make-json languages/ --no-purge` erneut ausführen.

## Release

Releases laufen über GitHub Releases und die GitHub Action `.github/workflows/build-deploy.yml`.

* `main` trägt immer die **kommende** Version im Plugin-Header von `sunflower-persons.php`.
* Erstelle auf GitHub ein Release mit dem passenden Tag, z.B. `v1.7.4` für `Version: 1.7.4`.
* Die Action prüft, ob Version und Tag zusammenpassen, baut JS, Changelog und ZIP, hängt das ZIP an das Release, legt ZIP, `version.txt` und `changelog.html` auf dem Update-Server ab und öffnet einen Pull Request, der die Version auf das nächste Patch-Level erhöht.
* Diesen Pull Request mergen, damit `main` bereit für das nächste Release ist.
* Für Minor- oder Major-Releases die Version in `sunflower-persons.php` vorher von Hand auf `main` anpassen.
* Tags mit `-alpha`, `-beta` oder `-rc` lösen kein Deployment aus.

Der Changelog (`changelog.html`) wird von `create-changelog.php` aus den Commit-Nachrichten zwischen den Tags erzeugt. Commits, die mit `publishing`, `Bump` oder `Merge` beginnen, werden ausgelassen. Schreibe Commit-Nachrichten deshalb so, dass sie im Changelog verständlich sind.
