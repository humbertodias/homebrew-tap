# Generated from packages/bennugd64.json (1.0.11, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.11"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.11/bennugd64-1.0.11-macos-arm64-static.tar.gz"
      sha256 "55bccd71ced9e34cabf0fc7e44cf21ab10bf7b03c96736366446b3115d9a6b44"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.11/bennugd64-1.0.11-macos-x86_64-static.tar.gz"
      sha256 "39f3a6da27fbb0daf644c7f9b61843398bb4a7baf00a96aa3368cf6fdbdc8e45"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.11/bennugd64-1.0.11-linux-x86_64-static.tar.gz"
      sha256 "98b44553cc05e83695e3e2820ad4289c27bb5772258f3bcd179d8d69f9d1ed4e"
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
