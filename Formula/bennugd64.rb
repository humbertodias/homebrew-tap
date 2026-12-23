# Generated from packages/bennugd64.json (1.0.15, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.15"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.15/bennugd64-1.0.15-macos-arm64-static.tar.gz"
      sha256 "6683000efd202ab0cae508a7888f637a33bb230c1ec711b2675d3ece3a541848"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.15/bennugd64-1.0.15-macos-x86_64-static.tar.gz"
      sha256 "5d9768ed7bbccb378e1a2b98cdfc2f7e7ed12cfc265889e76ec0c33adcf34b99"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.15/bennugd64-1.0.15-linux-x86_64-static.tar.gz"
      sha256 "40f4aed822c6fc622e9339c75c39b3793a12a8e7d893bfc047902f5492467bab"
    end
  end

  conflicts_with "bennugd64-shared", because: "both install the same binaries"

  def install
    bin.install "bgdc"
    bin.install "bgdi"
    bin.install "bgdi-dap"
    bin.install "bgdi-debug"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
  end
end
