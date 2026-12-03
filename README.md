# homebrew-tap

Homebrew formulae for my tools.

```sh
brew install nipunamadhushan/tap/<formula>
```

| Formula | What it is |
|---|---|
| [`cenv`](https://github.com/NipunaMadhushan/cenv) | Conda-style environments for Claude Code |

## Maintaining

To release a new version, update `url` and `sha256` in the formula (see [cenv's release steps](https://github.com/NipunaMadhushan/cenv#releasing)). CI installs each formula on macOS and Linux and runs `brew test` and `brew audit --strict --online`.

If `brew install` fails with "Your Command Line Tools are too outdated", update the Xcode Command Line Tools in System Settings → General → Software Update.
