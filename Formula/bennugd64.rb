# Generated from packages/bennugd64.json (1.0.6, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.6"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.6/bennugd64-1.0.6-macos-arm64-static.tar.gz"
      sha256 "d4632394629d1466f3ddbf53a5e2ac6fd02d6faf8573b51ec6ac1989297a92b3"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.6/bennugd64-1.0.6-macos-x86_64-static.tar.gz"
      sha256 "9365815b782cdca96e046944311d8fb40af54dcdc4309de6e0d17ed117654be8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.6/bennugd64-1.0.6-linux-x86_64-static.tar.gz"
      sha256 "6647d57131a0a9a59e47e40e980b4cb2a6ee7f3bdfeb087cd2d5115cfd91f6ce"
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
