# Homebrew tap

Formulae and casks for my apps.

## Mori

[Mori](https://github.com/Lorpaves/mori) is a Rust terminal coding agent based on [Dario Code](https://github.com/dario-codes/dario). This formula builds from source and installs `mori` without replacing `claude`.

If Homebrew requires tap trust, review [Formula/mori.rb](Formula/mori.rb) and run `brew trust --formula lorpaves/tap/mori` first. You don't need to trust the entire tap.

```bash
brew install lorpaves/tap/mori
mori --version
```

See [provider setup](https://github.com/Lorpaves/mori#configure-a-provider) for API keys and Codex sign-in. To upgrade, run `brew upgrade lorpaves/tap/mori`.

## Gloss

[Gloss](https://gloss.lorpaves.com) translates the text you select in any macOS app, with a model that runs on your Mac.

```bash
brew install --cask lorpaves/tap/gloss
```

## Flow

[Flow](https://github.com/Lorpaves/flow) is a personal offline-first task and project management desktop app for macOS.

```bash
brew install --cask lorpaves/tap/flow
```
