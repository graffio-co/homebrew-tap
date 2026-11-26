# Graffio tap

Homebrew casks for apps made by [Graffio](https://graffio.co).

## Ports

A macOS menu bar app that lists every dev server, database and container listening on your Mac.
[ports.graffio.co](https://ports.graffio.co)

```sh
brew install --cask graffio-co/tap/ports
```

Needs macOS 26 or later on Apple silicon. The cask also puts the `ports` command on your PATH.
Ports keeps itself up to date from inside the app.

To remove it, with its settings:

```sh
brew uninstall --zap --cask ports
```
