# Homebrew tap for the Mindstack factory runner

Formulas for [mindstack-factory-runner](https://github.com/foobatman/mindstack-factory-runner),
which runs Claude Code tasks in disposable microVMs on your Mac.

Add this tap once. Its address is needed because the repository name does not
start with `homebrew-`.

```sh
brew tap foobatman/tap https://github.com/foobatman/mindstack-factory-homebrew-tap
brew tap foobatman/mindstack-factory https://github.com/foobatman/mindstack-factory-homebrew-tap
```

Then:

```sh
brew install foobatman/mindstack-factory/factory-runner          # the stable release
brew install foobatman/mindstack-factory/factory-runner-latest   # or every new build, for testing
factory setup
```

Install one or the other: both provide the `factory` command.
`factory-runner-latest` appears here with the first build published after the tap
is connected, and `factory-runner` with the first stable release.

The formulas are written by that repository's workflows; do not edit them by hand.
