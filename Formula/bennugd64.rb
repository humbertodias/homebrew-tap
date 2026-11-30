# Generated from packages/bennugd64.json (1.0.5, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.5"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.5/bennugd64-1.0.5-macos-arm64-static.tar.gz"
      sha256 "bfd597b7b01f24c39384464216cde740e423494aa2fa458ce47e332360ee31c3"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.5/bennugd64-1.0.5-macos-x86_64-static.tar.gz"
      sha256 "82259e8bbc940e9f71c45d088250df91a718f23e7ca2abc0925b31e860764590"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.5/bennugd64-1.0.5-linux-x86_64-static.tar.gz"
      sha256 "56c46fe54b441f00893515bd5c4e78684d168cd3e05faadaf0d35508f6196b8b"
    end
  end

  conflicts_with "bennugd64-shared", because: "both install the same binaries"

  def install
    bin.install "bgdc"
    bin.install "bgdi"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
  end
end
