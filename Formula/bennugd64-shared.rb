# Generated from packages/bennugd64.json (1.0.10, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.10"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.10/bennugd64-1.0.10-macos-arm64-shared.tar.gz"
      sha256 "9613fe442269c9db659ac2c30e797fded53c1608e55aaa94b89411534d06323a"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.10/bennugd64-1.0.10-macos-x86_64-shared.tar.gz"
      sha256 "34e5f4c1b016e6d63b6691cd584a2f581c28d0f2a4694c7530f0f6a478adbfca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.10/bennugd64-1.0.10-linux-x86_64-shared.tar.gz"
      sha256 "79c6026eee427511a4f78182ee8c21a280efaa2d60a4d52163730eec6a5aa67c"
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
