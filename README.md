# scornz/tap

[![Test](https://github.com/scornz/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/scornz/homebrew-tap/actions/workflows/test.yml)

The Homebrew formula for [dojo](https://github.com/scornz/dojo), a terminal dashboard for your
Claude Code and Codex accounts across your machines.

## Install

```sh
brew install scornz/tap/dojo
```

Or `brew tap scornz/tap`, then `brew trust scornz/tap/dojo` and `brew install dojo`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "scornz/tap"
brew "scornz/tap/dojo", trusted: true
```

The first time you run `dojo`, it installs its own copy in `~/.local/bin` with a background daemon.
That copy updates itself, so you don't need `brew upgrade`.

## Uninstall

```sh
dojo daemon stop
brew uninstall dojo
```

This removes the Homebrew copy. dojo's own copy in `~/.local/bin` and your accounts in `~/.dojo`
stay.

## License

dojo is under the [MIT license](https://github.com/scornz/dojo/blob/main/LICENSE).
