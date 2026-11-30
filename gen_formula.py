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
    pattern = pkg.get("asset", "{name}-{version}-{target}-static.{ext}")
    return pattern.format(
        name=pkg["name"],
        version=version_token,
        target=target,
        ext=ext,
    )


def ruby_class_name(name):
    return "".join(part.capitalize() for part in name.replace("_", "-").split("-"))


def formula_text(pkg, sums, source_url):
    version = pkg["version"]
    tag = pkg.get("tag", version)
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

    install = "\n".join(f'    bin.install "{binary}"' for binary in pkg["bin"])
    tests = []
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
    return f'''# Generated from packages/{pkg["name"]}.json ({version}). See README.md to refresh.
class {ruby_class_name(pkg["name"])} < Formula
  desc "{pkg["desc"]}"
  homepage "{pkg["homepage"]}"
  version "{version}"
  license "{pkg["license"]}"

{body}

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
    tag = pkg.get("tag", version)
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
        folder = archive[: -(len(ext) + 1)]
        latest = asset_name(pkg, target, ext, "$version")
        latest_folder = latest[: -(len(ext) + 1)]
        base = f"https://github.com/{repo}/releases/download"
        architecture[arch] = {
            "url": f"{base}/{tag}/{archive}",
            "hash": sums[archive],
            "extract_dir": folder,
        }
        autoupdate[arch] = {
            "url": f"{base}/$version/{latest}",
            "extract_dir": latest_folder,
        }

    if not architecture:
        return None

    manifest = {
        "version": version,
        "description": pkg["desc"],
        "homepage": pkg["homepage"],
        "license": pkg["license"],
        "architecture": architecture,
        "bin": [f"{binary}.exe" for binary in pkg["bin"]],
        "checkver": "github",
        "autoupdate": {"architecture": autoupdate},
    }
    return json.dumps(manifest, indent=4) + "\n"


def update_readme(packages):
    readme_path = ROOT / "README.md"
    text = readme_path.read_text()
    start = "<!-- packages:start -->"
    end = "<!-- packages:end -->"
    if start not in text or end not in text:
        return
    lines = []
    for pkg in packages:
        lines.append(f'- [{pkg["name"]}]({pkg["homepage"]}) — {pkg["desc"]}')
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
    tag = pkg.get("tag", pkg["version"])
    source_url, sums = release_digests(pkg["repo"], tag)
    name = pkg["name"]

    brew_targets = [target for target in pkg["targets"] if target in BREW_TARGETS]
    if brew_targets:
        formula_path = ROOT / "Formula" / f"{name}.rb"
        formula_path.parent.mkdir(parents=True, exist_ok=True)
        formula_path.write_text(formula_text(pkg, sums, source_url))
        print(f"wrote {formula_path}")

    if any(target in SCOOP_ARCH for target in pkg["targets"]):
        scoop_path = ROOT / "bucket" / f"{name}.json"
        scoop_path.parent.mkdir(parents=True, exist_ok=True)
        scoop_path.write_text(scoop_text(pkg, sums, source_url))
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
