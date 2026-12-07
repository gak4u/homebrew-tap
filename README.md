# Homebrew tap for tui-desk

```sh
brew install gak4u/tap/tui-desk
```

This installs `desk`, [tui-desk](https://github.com/gak4u/tui-desk)'s one program: a desktop
for your terminal, with windows, a taskbar with a Start menu, themes and wallpapers. Then run
`desk`. Its Start menu opens these apps when they are installed:

```sh
brew install yazi micro btop mc chawan
```

Homebrew's own `desk` formula is a different program (a shell workspace manager), so the
name `gak4u/tap/tui-desk` is needed; the two cannot be installed together.

To update: `brew upgrade tui-desk`.

## Maintaining

`./bump.sh v0.7.1` points the formula at a new release, using that release's `SHA256SUMS`.
