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

Badges show reported [Homebrew install events](https://formulae.brew.sh/analytics/)
over rolling periods, including upgrades and reinstalls. A dash means no entry
in the report. The [counts](analytics.json) refresh daily.

<!-- packages:start -->
| Package | Description | 30 days | 90 days | 365 days |
|---|---|---:|---:|---:|
| [bennugd64](https://github.com/humbertodias/BennuGD64) | 64-bit fork of the BennuGD compiler and interpreter | ![bennugd64 installs over 30d][bennugd64-30d] | ![bennugd64 installs over 90d][bennugd64-90d] | ![bennugd64 installs over 365d][bennugd64-365d] |
| [bennugd64-shared](https://github.com/humbertodias/BennuGD64) | 64-bit fork of the BennuGD compiler and interpreter (shared modules) | ![bennugd64-shared installs over 30d][bennugd64-shared-30d] | ![bennugd64-shared installs over 90d][bennugd64-shared-90d] | ![bennugd64-shared installs over 365d][bennugd64-shared-365d] |
| [dcbver](https://github.com/humbertodias/dcbver) | Identify game engines and bytecode versions from game files | ![dcbver installs over 30d][dcbver-30d] | ![dcbver installs over 90d][dcbver-90d] | ![dcbver installs over 365d][dcbver-365d] |
| [fenix64](https://github.com/humbertodias/Fenix64) | 64-bit Fenix compiler, interpreter and graphics tools for 2D games | ![fenix64 installs over 30d][fenix64-30d] | ![fenix64 installs over 90d][fenix64-90d] | ![fenix64 installs over 365d][fenix64-365d] |
| [fenix64-shared](https://github.com/humbertodias/Fenix64) | 64-bit Fenix compiler, interpreter and graphics tools for 2D games (shared modules) | ![fenix64-shared installs over 30d][fenix64-shared-30d] | ![fenix64-shared installs over 90d][fenix64-shared-90d] | ![fenix64-shared installs over 365d][fenix64-shared-365d] |

[bennugd64-30d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27bennugd64%27%5D%5B%2730d%27%5D&label=brew&logo=homebrew&color=orange
[bennugd64-90d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27bennugd64%27%5D%5B%2790d%27%5D&label=brew&logo=homebrew&color=orange
[bennugd64-365d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27bennugd64%27%5D%5B%27365d%27%5D&label=brew&logo=homebrew&color=orange
[bennugd64-shared-30d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27bennugd64-shared%27%5D%5B%2730d%27%5D&label=brew&logo=homebrew&color=orange
[bennugd64-shared-90d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27bennugd64-shared%27%5D%5B%2790d%27%5D&label=brew&logo=homebrew&color=orange
[bennugd64-shared-365d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27bennugd64-shared%27%5D%5B%27365d%27%5D&label=brew&logo=homebrew&color=orange
[dcbver-30d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27dcbver%27%5D%5B%2730d%27%5D&label=brew&logo=homebrew&color=orange
[dcbver-90d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27dcbver%27%5D%5B%2790d%27%5D&label=brew&logo=homebrew&color=orange
[dcbver-365d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27dcbver%27%5D%5B%27365d%27%5D&label=brew&logo=homebrew&color=orange
[fenix64-30d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27fenix64%27%5D%5B%2730d%27%5D&label=brew&logo=homebrew&color=orange
[fenix64-90d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27fenix64%27%5D%5B%2790d%27%5D&label=brew&logo=homebrew&color=orange
[fenix64-365d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27fenix64%27%5D%5B%27365d%27%5D&label=brew&logo=homebrew&color=orange
[fenix64-shared-30d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27fenix64-shared%27%5D%5B%2730d%27%5D&label=brew&logo=homebrew&color=orange
[fenix64-shared-90d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27fenix64-shared%27%5D%5B%2790d%27%5D&label=brew&logo=homebrew&color=orange
[fenix64-shared-365d]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhumbertodias%2Fhomebrew-tap%2Fmain%2Fanalytics.json&query=%24%5B%27fenix64-shared%27%5D%5B%27365d%27%5D&label=brew&logo=homebrew&color=orange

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
