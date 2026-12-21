# sunflower-persons
WordPress Plugin for persons and teams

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
