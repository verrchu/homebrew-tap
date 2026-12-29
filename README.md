# My personal Homebrew tap

I maintain this collection of Homebrew cask definitions for macOS apps.

## Clockwise

[Clockwise][app] is a free time tracker with a floating timer and calendar. It keeps your tasks
and session history on your Mac. You need an Apple silicon Mac running macOS 26 or later.

**First launch.** Homebrew installed [Clockwise 0.1.0][release] in testing, but the
macOS security assessment (`spctl`) rejected it. This build has an ad hoc signature and
no Apple notarization. [Gatekeeper][apple] may block it from opening. To use the
[source build][source], first [uninstall](#uninstall) any Homebrew copy.

### Install

If you installed Clockwise manually, quit it and move your copy out of `~/Applications`
first. Leave unrelated apps in place. The command below installs `~/Applications/Clockwise.app`
and [trusts just this cask][trust].

```sh
brew install --cask --appdir="$HOME/Applications" verrchu/tap/clockwise
```

### Update

Quit Clockwise, then run

```sh
brew update
brew upgrade --cask --appdir="$HOME/Applications" verrchu/tap/clockwise
```

### Uninstall

Quit Clockwise, then run the following command. It keeps your [saved tasks][data] and settings.

```sh
brew uninstall --cask verrchu/tap/clockwise
```

See the [cask definition](Casks/clockwise.rb) and [maintenance checklist](Casks/README.md).

[app]: https://github.com/verrchu/clockwise
[release]: https://github.com/verrchu/clockwise/releases/tag/v0.1.0
[apple]: https://support.apple.com/en-us/102445
[source]: https://github.com/verrchu/clockwise/tree/v0.1.0#run-the-timer
[trust]: https://docs.brew.sh/Tap-Trust
[data]: https://github.com/verrchu/clockwise#saved-tasks
