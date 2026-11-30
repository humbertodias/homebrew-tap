#!/usr/bin/env python3
"""Regenerate Formula/bennugd64.rb from a GitHub release.

    ./gen_formula.py 1.0.5 > Formula/bennugd64.rb

Checksums come from each asset's sha256 digest on the release. Only the
static desktop archives are published: macOS arm64, macOS x86_64, and
Linux x86_64.
"""
import json
import subprocess
import sys

REPO = "humbertodias/BennuGD64"
TARGETS = {
    "macos-arm64": ("on_macos", "on_arm"),
    "macos-x86_64": ("on_macos", "on_intel"),
    "linux-x86_64": ("on_linux", "on_intel"),
}


def main():
    tag = sys.argv[1]
    version = tag.lstrip("v")
    url = f"https://api.github.com/repos/{REPO}/releases/tags/{tag}"
    payload = subprocess.run(
        ["curl", "-fsSL", "-H", "Accept: application/vnd.github+json", url],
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

    blocks = {"on_macos": [], "on_linux": []}
    for target, (os_block, arch_block) in TARGETS.items():
        archive = f"bennugd64-{version}-{target}-static.tar.gz"
        if archive not in sums:
            sys.exit(f"{archive} missing from {url}")
        blocks[os_block].append(
            f"    {arch_block} do\n"
            f"      url \"https://github.com/{REPO}/releases/download/{tag}/{archive}\"\n"
            f"      sha256 \"{sums[archive]}\"\n"
            f"    end"
        )

    linux = ""
    if blocks["on_linux"]:
        linux = f"""
  on_linux do
{chr(10).join(blocks["on_linux"])}
  end
"""

    print(f'''# Generated from the {tag} release digests. See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/{REPO}"
  version "{version}"
  license "Zlib"

  on_macos do
{chr(10).join(blocks["on_macos"])}
  end
{linux}
  def install
    bin.install "bgdc"
    bin.install "bgdi"
  end

  test do
    assert_match "BGDC #{{version}}", shell_output("#{{bin}}/bgdc --help")
    assert_match "BGDI #{{version}}", shell_output("#{{bin}}/bgdi 2>&1", 255)
  end
end''')


if __name__ == "__main__":
    main()
