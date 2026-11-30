# Generated from packages/bennugd64.json (1.0.5, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.5"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.5/bennugd64-1.0.5-macos-arm64-shared.tar.gz"
      sha256 "90f993d93d921526fcd82c2ac68f1a61cb97375300751c25e2f1551a4ca59327"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.5/bennugd64-1.0.5-macos-x86_64-shared.tar.gz"
      sha256 "2dcd4696b2f9fa808965fe8c5c1fc96c469a84bb9007da7b7f705880eb86da0d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.5/bennugd64-1.0.5-linux-x86_64-shared.tar.gz"
      sha256 "7a2709ff991c92ce83c2c977fd45a69406f4d83395f5854e174914257a0f734e"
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
