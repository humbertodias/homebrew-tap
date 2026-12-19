# humbertodias/tap

Game development tools for macOS and Linux via Homebrew and Windows via Scoop.

## Install

Replace `<name>` with a [package name](#packages), such as `fenix64`.

### Homebrew · macOS and Linux

```sh
brew install humbertodias/tap/<name>
```

### Scoop · Windows

```powershell
# Add the bucket once
scoop bucket add humbertodias https://github.com/humbertodias/homebrew-tap
scoop install humbertodias/<name>
```

## Packages

Install only one build per project. The default and `-shared` builds provide the same commands.

<!-- packages:start -->

| Package | Description | Shared build |
|---|---|---|
| [bennugd64](https://github.com/humbertodias/BennuGD64) | 64-bit fork of the BennuGD compiler and interpreter | `bennugd64-shared` |
| [dcbver](https://github.com/humbertodias/dcbver) | Identify game engines and bytecode versions from game files | — |
| [fenix64](https://github.com/humbertodias/Fenix64) | 64-bit Fenix compiler, interpreter and graphics tools for 2D games | `fenix64-shared` |

<details>
<summary><strong>Homebrew install statistics</strong></summary>

| Formula | 30 days | 90 days | 365 days |
|---|---:|---:|---:|
| `bennugd64` | ![bennugd64 installs over 30d][bennugd64-30d] | ![bennugd64 installs over 90d][bennugd64-90d] | ![bennugd64 installs over 365d][bennugd64-365d] |
| `bennugd64-shared` | ![bennugd64-shared installs over 30d][bennugd64-shared-30d] | ![bennugd64-shared installs over 90d][bennugd64-shared-90d] | ![bennugd64-shared installs over 365d][bennugd64-shared-365d] |
| `dcbver` | ![dcbver installs over 30d][dcbver-30d] | ![dcbver installs over 90d][dcbver-90d] | ![dcbver installs over 365d][dcbver-365d] |
| `fenix64` | ![fenix64 installs over 30d][fenix64-30d] | ![fenix64 installs over 90d][fenix64-90d] | ![fenix64 installs over 365d][fenix64-365d] |
| `fenix64-shared` | ![fenix64-shared installs over 30d][fenix64-shared-30d] | ![fenix64-shared installs over 90d][fenix64-shared-90d] | ![fenix64-shared installs over 365d][fenix64-shared-365d] |

[Homebrew Analytics](https://formulae.brew.sh/analytics/) includes upgrades and reinstalls.
A dash means no reported data. [Counts](analytics.json) refresh daily.

</details>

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

<details>
<summary><strong>For maintainers · Add or update a package</strong></summary>

Edit the repository, version, release archives, binaries and tests in
`packages/<name>.json`. The generator reads checksums from GitHub Releases
and updates the Homebrew formulas, Scoop manifests and README.

```sh
./gen_formula.py bennugd64         # Regenerate one package
./gen_formula.py bennugd64 1.0.11  # Set a version and regenerate
```

Commit the package definition, generated files in `Formula/` and `bucket/`,
and any README changes together. After publishing, verify the installation.

```sh
brew update && brew reinstall humbertodias/tap/<name>
```

</details>
