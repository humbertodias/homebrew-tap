# humbertodias/tap

```sh
brew install humbertodias/tap/bennugd64
```

[BennuGD64](https://github.com/humbertodias/BennuGD64) — a 64-bit fork of BennuGD.
The formula installs the static binaries: `bgdc` (compiler) and `bgdi` (interpreter).

Bottles are the prebuilt release archives, so nothing compiles at install time.
macOS (Apple Silicon and Intel) and Linux x86_64.

## Refreshing the formula for a new release

`Formula/bennugd64.rb` pins a version and the SHA256 checksums of the static
archives (`macos-arm64`, `macos-x86_64`, `linux-x86_64`). Regenerate it rather
than hand-editing:

```sh
./gen_formula.py 1.0.5 > Formula/bennugd64.rb
git commit -am "bennugd64 1.0.5" && git push
```

Then verify against a real install:

```sh
brew update && brew reinstall bennugd64 && bgdc --help
```
