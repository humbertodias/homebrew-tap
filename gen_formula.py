#!/usr/bin/env python3
"""Generate Homebrew formulae and Scoop manifests from packages/*.json.

    ./gen_formula.py                 # every package
    ./gen_formula.py bennugd64       # one package
    ./gen_formula.py bennugd64 1.0.6 # set version, then regenerate

packages/<name>.json is the only file to edit. Formula/*.rb and bucket/*.json
are generated from it and from the GitHub release checksums.
"""
import json
import subprocess
import sys
from pathlib import Path
from urllib.parse import urlencode

from update_analytics import PERIODS

ROOT = Path(__file__).resolve().parent
PACKAGES = ROOT / "packages"

BREW_TARGETS = {
    "macos-arm64": ("on_macos", "on_arm"),
    "macos-x86_64": ("on_macos", "on_intel"),
    "linux-arm64": ("on_linux", "on_arm"),
    "linux-x86_64": ("on_linux", "on_intel"),
}
SCOOP_ARCH = {
    "windows-x86_64": "64bit",
    "windows-i386": "32bit",
    "windows-arm64": "arm64",
}


def release_digests(repo, tag):
    url = f"https://api.github.com/repos/{repo}/releases/tags/{tag}"
    payload = subprocess.run(
        ["curl", "-fsSL", "-A", "homebrew-tap", "-H", "Accept: application/vnd.github+json", url],
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    release = json.loads(payload)
    sums = {}
    for asset in release["assets"]:
        digest = asset.get("digest") or ""
        if digest.startswith("sha256:"):
            sums[asset["name"]] = digest.removeprefix("sha256:")
    return url, sums


def asset_name(pkg, target, ext, version_token):
    pattern = pkg.get("asset", "{name}-{version}-{target}-{linkage}.{ext}")
    return pattern.format(
        name=pkg["name"],
        version=version_token,
        target=pkg.get("asset_targets", {}).get(target, target),
        ext=ext,
        linkage=pkg.get("linkage", "static"),
    )


def release_tag(pkg):
    return pkg.get("tag", pkg.get("tag_prefix", "") + pkg["version"])


def expand(pkg):
    """One installable variant per linkage. The default keeps the package name."""
    linkages = pkg.get("linkages")
    if not linkages:
        return [{**pkg, "formula": pkg["name"], "layout": pkg.get("layout", "bin"), "conflicts": []}]

    specs = []
    for item in linkages:
        if isinstance(item, str):
            specs.append({"name": item, "layout": "libexec" if item == "shared" else "bin"})
        else:
            specs.append({
                "name": item["name"],
                "layout": item.get("layout", "libexec" if item["name"] == "shared" else "bin"),
            })
    default = pkg.get("default_linkage", specs[0]["name"])
    formulas = [
        pkg["name"] if spec["name"] == default else f"{pkg['name']}-{spec['name']}"
        for spec in specs
    ]
    variants = []
    for spec, formula in zip(specs, formulas):
        desc = pkg["desc"]
        if spec["name"] != default:
            desc = f"{desc} ({spec['name']} modules)"
        variants.append({
            **pkg,
            "formula": formula,
            "linkage": spec["name"],
            "layout": spec["layout"],
            "desc": desc,
            "conflicts": [other for other in formulas if other != formula],
        })
    return variants


def ruby_class_name(name):
    return "".join(part.capitalize() for part in name.replace("_", "-").split("-"))


def install_lines(pkg):
    if pkg.get("layout") == "libexec":
        lines = ["    libexec.install Dir[\"*\"]"]
        if pkg.get("chmod_bin"):
            lines.extend(f'    chmod 0755, libexec/"{binary}"' for binary in pkg["bin"])
        lines.extend(f'    bin.write_exec_script libexec/"{binary}"' for binary in pkg["bin"])
        return "\n".join(lines)
    return "\n".join(f'    bin.install "{binary}"' for binary in pkg["bin"])


def formula_text(pkg, sums, source_url):
    version = pkg["version"]
    tag = release_tag(pkg)
    repo = pkg["repo"]
    blocks = {"on_macos": [], "on_linux": []}
    for target, ext in pkg["targets"].items():
        if target not in BREW_TARGETS:
            continue
        os_block, arch_block = BREW_TARGETS[target]
        archive = asset_name(pkg, target, ext, version)
        if archive not in sums:
            sys.exit(f"{archive} missing from {source_url}")
        blocks[os_block].append(
            f"    {arch_block} do\n"
            f'      url "https://github.com/{repo}/releases/download/{tag}/{archive}"\n'
            f'      sha256 "{sums[archive]}"\n'
            f"    end"
        )

    os_parts = []
    for os_name in ("on_macos", "on_linux"):
        if blocks[os_name]:
            os_parts.append(f"  {os_name} do\n" + "\n".join(blocks[os_name]) + "\n  end")

    install = install_lines(pkg)
    conflicts = ""
    if pkg.get("conflicts"):
        quoted = ", ".join(f'"{name}"' for name in pkg["conflicts"])
        conflicts = f"\n  conflicts_with {quoted}, because: \"both install the same binaries\"\n"
    tests = [f'    ENV["{key}"] = "{value}"' for key, value in pkg.get("test_env", {}).items()]
    for test in pkg.get("tests", []):
        binary = test["bin"]
        args = test.get("args", "")
        command = f"#{{bin}}/{binary}"
        if args:
            command += f" {args}"
        match = test["match"].replace("{version}", "#{version}")
        status = test.get("status", 0)
        if status:
            tests.append(
                f'    assert_match "{match}", shell_output("{command} 2>&1", {status})'
            )
        else:
            tests.append(f'    assert_match "{match}", shell_output("{command}")')

    body = "\n\n".join(os_parts)
    license_line = f'  license "{pkg["license"]}"\n' if pkg.get("license") else ""
    linkage = pkg.get("linkage")
    suffix = f", {linkage}" if linkage else ""
    return f'''# Generated from packages/{pkg["name"]}.json ({version}{suffix}). See README.md to refresh.
class {ruby_class_name(pkg["formula"])} < Formula
  desc "{pkg["desc"]}"
  homepage "{pkg["homepage"]}"
  version "{version}"
{license_line}
{body}
{conflicts}
  def install
{install}
  end

  test do
{chr(10).join(tests)}
  end
end
'''


def scoop_text(pkg, sums, source_url):
    version = pkg["version"]
    tag = release_tag(pkg)
    latest_tag = pkg.get("tag_prefix", "") + "$version"
    repo = pkg["repo"]
    architecture = {}
    autoupdate = {}
    for target, ext in pkg["targets"].items():
        arch = SCOOP_ARCH.get(target)
        if arch is None:
            continue
        archive = asset_name(pkg, target, ext, version)
        if archive not in sums:
            sys.exit(f"{archive} missing from {source_url}")
        latest = asset_name(pkg, target, ext, "$version")
        base = f"https://github.com/{repo}/releases/download"
        architecture[arch] = {
            "url": f"{base}/{tag}/{archive}",
            "hash": sums[archive],
        }
        autoupdate[arch] = {
            "url": f"{base}/{latest_tag}/{latest}",
        }
        if not pkg.get("flat_archive"):
            architecture[arch]["extract_dir"] = archive[: -(len(ext) + 1)]
            autoupdate[arch]["extract_dir"] = latest[: -(len(ext) + 1)]

    if not architecture:
        return None

    manifest = {
        "version": version,
        "description": pkg["desc"],
        "homepage": pkg["homepage"],
        "license": pkg.get("license") or "Unknown",
        "architecture": architecture,
        "bin": [f"{binary}.exe" for binary in pkg["bin"]],
        "checkver": "github",
        "autoupdate": {"architecture": autoupdate},
    }
    return json.dumps(manifest, indent=4) + "\n"


def badge_url(name, period):
    params = urlencode({
        "url": "https://raw.githubusercontent.com/humbertodias/homebrew-tap/main/analytics.json",
        "query": f"$['{name}']['{period}']",
        "label": "brew",
        "logo": "homebrew",
        "color": "orange",
    })
    return f"https://img.shields.io/badge/dynamic/json?{params}"


def update_readme(packages):
    readme_path = ROOT / "README.md"
    text = readme_path.read_text()
    start = "<!-- packages:start -->"
    end = "<!-- packages:end -->"
    if start not in text or end not in text:
        return
    lines = ["", "| Package | Description | Shared build |", "|---|---|---|"]
    stats = ["| Formula | 30 days | 90 days | 365 days |", "|---|---:|---:|---:|"]
    references = []
    for pkg in packages:
        variants = expand(pkg)
        alternatives = ", ".join(
            f'`{v["formula"]}`' for v in variants if v["formula"] != pkg["name"]
        )
        lines.append(
            f'| [{pkg["name"]}]({pkg["homepage"]}) | {pkg["desc"]} | {alternatives or "—"} |'
        )
        if not any(target in BREW_TARGETS for target in pkg["targets"]):
            continue
        for variant in variants:
            name = variant["formula"]
            cells = [f"`{name}`"]
            for period in PERIODS:
                key = f"{name}-{period}"
                cells.append(f"![{name} installs over {period}][{key}]")
                references.append(f"[{key}]: {badge_url(name, period)}")
            stats.append("| " + " | ".join(cells) + " |")
    lines.extend([
        "", "<details>", "<summary><strong>Homebrew install statistics</strong></summary>",
        "", *stats, "",
        "[Homebrew Analytics](https://formulae.brew.sh/analytics/) includes upgrades and reinstalls.",
        "A dash means no reported data. [Counts](analytics.json) refresh daily.",
        "", "</details>", "", *references, "",
    ])
    block = start + "\n" + "\n".join(lines) + "\n" + end
    pre, rest = text.split(start, 1)
    _, post = rest.split(end, 1)
    readme_path.write_text(pre + block + post)


def load_package(path, version=None):
    pkg = json.loads(path.read_text())
    if version:
        pkg["version"] = version
        path.write_text(json.dumps(pkg, indent=4) + "\n")
    return pkg


def generate(pkg):
    tag = release_tag(pkg)
    source_url, sums = release_digests(pkg["repo"], tag)
    brew_targets = [target for target in pkg["targets"] if target in BREW_TARGETS]
    windows = any(target in SCOOP_ARCH for target in pkg["targets"])

    for variant in expand(pkg):
        if brew_targets:
            formula_path = ROOT / "Formula" / f"{variant['formula']}.rb"
            formula_path.parent.mkdir(parents=True, exist_ok=True)
            formula_path.write_text(formula_text(variant, sums, source_url))
            print(f"wrote {formula_path}")
        if windows:
            scoop_path = ROOT / "bucket" / f"{variant['formula']}.json"
            scoop_path.parent.mkdir(parents=True, exist_ok=True)
            scoop_path.write_text(scoop_text(variant, sums, source_url))
            print(f"wrote {scoop_path}")


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else None
    version = sys.argv[2] if len(sys.argv) > 2 else None
    paths = sorted(PACKAGES.glob("*.json"))
    if name:
        paths = [PACKAGES / f"{name}.json"]
        if not paths[0].is_file():
            sys.exit(f"missing {paths[0]}")

    packages = [load_package(path, version if path.stem == name else None) for path in paths]
    for pkg in packages:
        generate(pkg)
    update_readme(sorted((json.loads(path.read_text()) for path in PACKAGES.glob("*.json")), key=lambda pkg: pkg["name"]))


if __name__ == "__main__":
    main()
