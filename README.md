# Homebrew tap for the Mindstack factory

Formulas for [mindstack-factory-runner](https://github.com/foobatman/mindstack-factory-runner),
which runs Claude Code tasks in disposable microVMs on your Mac.

Add this tap once. Its address is needed because the repository name does not
start with `homebrew-`, and Homebrew needs your trust to load its packages.

```sh
brew tap foobatman/mindstack-factory https://github.com/foobatman/mindstack-factory-homebrew-tap
brew trust foobatman/mindstack-factory
```

Then install the newest build and set it up:

```sh
brew install foobatman/mindstack-factory/factory-runner-latest
factory runner setup
```

| Package | What it is |
| --- | --- |
| `factory-runner-latest` | The newest published build |
| `factory-runner` | The stable release; it appears here with the first one |
| `factory` | The shared `factory` command, installed with either of them |

Install `factory-runner` or `factory-runner-latest`, not both.

The formulas are written by that repository's release scripts; do not edit them by
hand.
