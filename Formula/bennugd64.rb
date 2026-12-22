# Generated from packages/bennugd64.json (1.0.12, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.12"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.12/bennugd64-1.0.12-macos-arm64-static.tar.gz"
      sha256 "690ca0072edc9974b3ba511b05316437dccc0f5a8c3935194a3ce0843938ca47"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.12/bennugd64-1.0.12-macos-x86_64-static.tar.gz"
      sha256 "2702e9f56a8fef6d0891f526882a638084a035df693ad2031d177656bae43080"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.12/bennugd64-1.0.12-linux-x86_64-static.tar.gz"
      sha256 "5904cf6205b36d1a270fd1eb148f19d657d4f434e5e59d2d6015c3f71c509777"
    end
  end

  conflicts_with "bennugd64-shared", because: "both install the same binaries"

  def install
    bin.install "bgdc"
    bin.install "bgdi"
    bin.install "bgdi-dap"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
  end
end
