# Clockwise cask checklist

Start after the owner has published a versioned ZIP on [GitHub Releases][releases].
Keep binaries in the app repository. Never point a cask at a draft or an expiring link.

1. Download the public Apple silicon ZIP without signing in. Run `shasum -a 256` on the ZIP
   and compare the result with both the published checksum and the reviewed local build.
   Stop if any digest differs. Confirm the app version, bundle identifier, minimum macOS
   version and signature against the approved release.
2. In a pull request, add or update `Casks/clockwise.rb` using the [Cask Cookbook][book].
   Pin the version, public asset URL and ZIP digest. Declare the arm64 and macOS requirements
   and the `Clockwise.app` artifact. Keep quarantine and Gatekeeper enabled.
3. On a clean test Mac, check out the PR in the test tap. Run `brew style Casks/clockwise.rb`
   and `brew audit --cask --online verrchu/tap/clockwise` against that revision. Review the
   recipe and [Homebrew trust settings][trust] before testing.
4. Follow the [installation tests][tests] with sample data. Check fresh installation, first
   launch, upgrade and removal. Verify that updates preserve saved work and that installation
   stops safely if an unrelated app already uses the same filename. Never force an overwrite.
5. Record the results and any launch restrictions in the PR. An ad hoc signature lacks
   Developer ID verification. Without notarization, [macOS may block first launch][apple].
   Document what happened with default protections in place.

After review and merge, check the live cask before updating the [tap README](../README.md)
with installation instructions. For each update, use a new version and repeat these checks.

[releases]: https://github.com/verrchu/clockwise/releases
[book]: https://docs.brew.sh/Cask-Cookbook
[trust]: https://docs.brew.sh/Tap-Trust
[tests]: https://github.com/verrchu/clockwise/issues/178
[apple]: https://support.apple.com/en-us/102445
