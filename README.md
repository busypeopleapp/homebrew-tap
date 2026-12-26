# homebrew-tap

The [Homebrew](https://brew.sh) tap of the BusyPeople apps. Today:

| Package | What | Install |
| --- | --- | --- |
| [`desktop`](#desktop) | The [desktop app](https://github.com/busypeopleapp/desktop), in beta, on macOS 13 or later | `brew install --cask busypeopleapp/tap/desktop` |
| [`bp`](#bp) | The [command line app](https://github.com/busypeopleapp/cli), on macOS and Linux | `brew install busypeopleapp/tap/bp` |

## desktop

The app isn't notarized by Apple yet, so macOS blocks it. To open it, after the install and after each `brew upgrade` of it, remove the mark macOS puts on downloaded files:

```sh
xattr -dr com.apple.quarantine /Applications/BusyPeople.app
```

This skips macOS's check of the app. Homebrew has already compared the download with the checksum in this tap.

If you installed the app from its `.dmg` before, quit it, then add `--force` to the install command: Homebrew replaces it. Your workspaces stay.

### Updates

The app updates itself, and `brew upgrade` updates it too when it is behind this tap. As long as BusyPeople is in beta, the tap has the latest beta. From the first stable version on, it only has stable ones; to keep getting betas, turn on "Receive beta updates" in the menu of the app's icon.

### Uninstall

```sh
brew uninstall --cask busypeopleapp/tap/desktop         # keeps your workspaces and settings
brew uninstall --cask --zap busypeopleapp/tap/desktop   # removes them too
```

Sessions stay in the Keychain either way: sign out in the app first to remove them.

## bp

```sh
brew upgrade busypeopleapp/tap/bp     # moves to the latest version
brew uninstall busypeopleapp/tap/bp   # keeps your settings
```

It comes with its man pages (`man bp`) and its completion for bash, zsh and fish, which work once [your shell loads Homebrew's](https://docs.brew.sh/Shell-Completion). The tap only has stable versions.

Your settings and the list of your workspaces stay in `~/.config/busypeople` after an uninstall. To remove your sessions too, run `bp auth logout --all` before you uninstall it.

## How it works

The [update workflow](.github/workflows/update.yml) looks at the apps' releases every hour, so that their repositories need no access to this one. For each package that is behind:

1. [`update.sh`](scripts/update.sh) downloads the release's files, checks that the app's publish workflow built them from the release's tag, and writes the version and the checksums.
2. [`check.sh`](scripts/check.sh) audits the package, installs it, then uninstalls it.
3. [`commit.sh`](scripts/commit.sh) commits the change to `main`.

When a package fails, the others are still updated. To update without waiting, run it by hand: `gh workflow run update.yml`.

The rules of `main` want reviewed pull requests, so the workflow commits as our release bot, a GitHub App they let through, and GitHub signs its commits. The bot must be installed on this repository. Its client ID is the variable `RELEASE_BOT_CLIENT_ID`; its private key is the secret `RELEASE_BOT_PRIVATE_KEY` of the environment `release-bot`, limited to the branch `main`: not a secret of the repository, which a workflow changed on another branch could read.

## Check a change

```sh
scripts/check.sh desktop
```

It needs Homebrew, and a Mac for a cask. Pull requests also install each package, which you can do with `--install`: it quits an app that is running, and uninstalls the package afterwards.

Once the desktop app is notarized, remove the `caveats` from its cask, and the part about `xattr` from this page.

## Add a package

1. Write its cask in `Casks/` or its formula in `Formula/`.
2. Describe it in `packages/<name>.sh`: everything the scripts need to know about it is there, as [`package.sh`](scripts/package.sh) explains.
3. Add it to the systems it installs on in the [checks](.github/workflows/checks.yml), and to this page.
