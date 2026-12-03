# Generated from packages/bennugd64.json (1.0.7, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.7"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.7/bennugd64-1.0.7-macos-arm64-static.tar.gz"
      sha256 "d676ce670854f98cb4ced6f19c2888e6766fac1ee992ac24d9f33c662bca65a9"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.7/bennugd64-1.0.7-macos-x86_64-static.tar.gz"
      sha256 "03cb31e465326768aee1b37b9f630f2f428741e6393e53f9a655d9552416b62f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.7/bennugd64-1.0.7-linux-x86_64-static.tar.gz"
      sha256 "3be5a5359d5263fe251bcbdcc41ad68710dd845711daef1837220954a7b6b0c3"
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
