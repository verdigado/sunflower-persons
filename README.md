# Sunflower Persons

WordPress plugin to present persons and teams, e.g. board members, parliamentary groups, candidates or staff. Made by [verdigado eG](https://verdigado.com) for the [Sunflower](https://sunflower-theme.de/) themes.

## Features

* Custom post type **Person** with photo, biography, contact details, office, mandate, constituency, social media profiles and offices with staff
* Hierarchical **groups** and tags to organize persons
* Single page per person (`/person/<name>/`) with contact details and related posts, can be disabled per person
* Block **Person(en)** to show a single person or a list as list, grid or carousel, with optional group filter buttons
* Connect posts with persons in the editor, via quick edit or bulk edit. Connected persons are shown below the post.

## Requirements

* WordPress 6.8+
* PHP 8.2+
* Theme Sunflower or Sunflower 26 recommended

## Installation

Download `sunflower-persons-vX.Y.Z.zip` from the [latest release](https://github.com/verdigado/sunflower-persons/releases/latest) (not the *Source code* archive) and upload it via `Plugins -> Add New -> Upload Plugin`. Updates are delivered automatically via the Sunflower update server.

## Documentation

The documentation is in German:

* [Overview](docs/index.md)
* [Redaktion](docs/redaktion.md): creating persons, groups, the block, connecting posts
* [Entwicklung](docs/entwicklung.md): data model, templates, hooks, build, translations, updates, release

## Development

```sh
npm install && composer install
npm run build          # build blocks and editor plugins (src/ -> build/)
npm run compile:css    # compile SCSS (sass/ -> assets/css/)
composer lint:wpcs     # PHPCS
npm run bundle         # create ../sunflower-persons.zip
```

See [docs/entwicklung.md](docs/entwicklung.md) for details.

## Release

Stable releases are built and deployed automatically via GitHub Actions when a [GitHub Release](https://github.com/verdigado/sunflower-persons/releases) is published.

The plugin version is managed automatically: `main` always carries the upcoming version in the plugin header of `sunflower-persons.php`, and the workflow bumps it to the next patch level after a successful release.

1. Create a GitHub Release with a `v`-prefixed tag matching the version in `sunflower-persons.php` (e.g. `v1.7.4` for `Version: 1.7.4`).
2. The GitHub Action *Build and Deploy* (`.github/workflows/build-deploy.yml`)
    - checks that the plugin version matches the tag (aborts otherwise),
    - builds JS, creates the changelog and the ZIP bundle,
    - uploads the ZIP as release artifact,
    - deploys ZIP, `version.txt` and `changelog.html` to the update server,
    - opens a pull request `Bump version to x.y.z+1`.
3. Merge the bump pull request, so `main` is ready for the next release.

**Important:** For minor or major releases, update the version in `sunflower-persons.php` on `main` manually before creating the release.

Tags containing `-alpha`, `-beta` or `-rc` do not trigger a deployment.

## License

GNU General Public License, see [LICENSE](LICENSE).
