# homebrew-tap

Homebrew tap for these apps:

- [Gloss](https://github.com/djordjejanjic/gloss) — translates the words you select while you read, on your Mac or with your own API key
- [omni-converter](https://github.com/djordjejanjic/omni-converter) — a lightweight macOS image converter

## Installation

```bash
brew install --cask djordjejanjic/tap/gloss
brew install --cask djordjejanjic/tap/omni-converter
```

## Updating

```bash
brew update
brew upgrade --cask gloss
brew upgrade --cask omni-converter
```

## Uninstalling

```bash
brew uninstall --cask gloss
brew uninstall --cask omni-converter
brew untap djordjejanjic/tap
```

## Development

To create a new release:

1. Build and notarize the app: `make release`
2. Create a GitHub release with the `.zip` file
3. Update the Cask with the new version and SHA256
4. Test: `brew install --cask ./Casks/omni-converter.rb`
