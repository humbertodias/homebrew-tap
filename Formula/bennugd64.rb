# Generated from packages/bennugd64.json (1.0.9, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.9"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.9/bennugd64-1.0.9-macos-arm64-static.tar.gz"
      sha256 "11cd78216cb01c30545d108d4fd4d83870abf186cc85db1e2073e9a6518c41ba"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.9/bennugd64-1.0.9-macos-x86_64-static.tar.gz"
      sha256 "36a755687315c575d7db80e4808330729406b22530e6d91193018e2cb626951e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.9/bennugd64-1.0.9-linux-x86_64-static.tar.gz"
      sha256 "550115bac6736c3b4ef34a671430f563d9d13c59c7e8e4ef19297dc3c3916a54"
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
