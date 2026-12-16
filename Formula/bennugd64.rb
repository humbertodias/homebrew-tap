# Generated from packages/bennugd64.json (1.0.10, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.10"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.10/bennugd64-1.0.10-macos-arm64-static.tar.gz"
      sha256 "3ba812f7a9ad5fc6d8703653fe6f9151c281863e08cbf932f9a448cdb0714062"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.10/bennugd64-1.0.10-macos-x86_64-static.tar.gz"
      sha256 "8c17dba348eb0258247638780419bf5a49ec92d0d24500302b28f6bb1dbf7334"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.10/bennugd64-1.0.10-linux-x86_64-static.tar.gz"
      sha256 "7c1447e76d0358ea39c5aef4579ec447c402510b0e3b904a642470cd659cf118"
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
