# humbertodias/tap

Homebrew tap and Scoop bucket. Each package is described once in
`packages/<name>.json`. `./gen_formula.py` writes `Formula/<name>.rb` and
`bucket/<name>.json` from that file and the GitHub release checksums.

## Install

macOS and Linux:

```sh
brew install humbertodias/tap/<name>
```

Windows, once per machine:

```sh
scoop bucket add humbertodias https://github.com/humbertodias/homebrew-tap
scoop install humbertodias/<name>
```

`<name>` is the package for the default build. A shared build is a second
package, `<name>-shared`, and the two conflict because both install the same
binaries.

## Packages

<!-- packages:start -->
- [bennugd64](https://github.com/humbertodias/BennuGD64) — 64-bit fork of the BennuGD compiler and interpreter
- [bennugd64-shared](https://github.com/humbertodias/BennuGD64) — 64-bit fork of the BennuGD compiler and interpreter (shared modules)
- [dcbver](https://github.com/humbertodias/dcbver) — Identify game engines and bytecode versions from game files
- [fenix64](https://github.com/humbertodias/Fenix64) — 64-bit Fenix compiler, interpreter and graphics tools for 2D games
- [fenix64-shared](https://github.com/humbertodias/Fenix64) — 64-bit Fenix compiler, interpreter and graphics tools for 2D games (shared modules)
<!-- packages:end -->

## Add or update a package

Edit `packages/<name>.json`: repository, version, binaries, tests, and which
release archives exist. Then regenerate instead of editing the formula or the
Scoop manifest by hand:

```sh
./gen_formula.py bennugd64
./gen_formula.py bennugd64 1.0.6   # set the version, then regenerate
```

Commit `packages/<name>.json` together with the generated `Formula/<name>.rb`
and `bucket/<name>.json`. Homebrew and Scoop install those generated files.

Verify a Homebrew install:

```sh
brew update && brew reinstall <name>
```
