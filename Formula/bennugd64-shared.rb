# Generated from packages/bennugd64.json (1.0.9, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.9"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.9/bennugd64-1.0.9-macos-arm64-shared.tar.gz"
      sha256 "9afb67aeaccfa54a305c8d2b1c95c2e37f534801d0e57b6e11af102fd7cc62fc"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.9/bennugd64-1.0.9-macos-x86_64-shared.tar.gz"
      sha256 "15d6865fd07a849783e6df895b23f0a5e47b8faff2d3796d90e8d2212a819c8a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.9/bennugd64-1.0.9-linux-x86_64-shared.tar.gz"
      sha256 "8feafc3fc8bda53ebd1b2448f18fff9a3b18a17aade4cc11d355953031c4dcd4"
    end
  end

  conflicts_with "bennugd64", because: "both install the same binaries"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bgdc"
    bin.write_exec_script libexec/"bgdi"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
  end
end
