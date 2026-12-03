# Generated from packages/bennugd64.json (1.0.7, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.7"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.7/bennugd64-1.0.7-macos-arm64-shared.tar.gz"
      sha256 "9e2e90f407e23a5d464114ee2b429b3d9407d03db3123e1b90696e83589f9897"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.7/bennugd64-1.0.7-macos-x86_64-shared.tar.gz"
      sha256 "147f058f0786a1eac73d2d6f137988e7a9b083794c23348f6e4390ad55181350"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.7/bennugd64-1.0.7-linux-x86_64-shared.tar.gz"
      sha256 "a0e15848c112c91d9a2bb9f609e57b56d533cc53d2b36461969912db6e6b1f03"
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
