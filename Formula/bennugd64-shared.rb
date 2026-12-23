# Generated from packages/bennugd64.json (1.0.15, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.15"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.15/bennugd64-1.0.15-macos-arm64-shared.tar.gz"
      sha256 "8aa6b2827ae1e1ad3d769c091356d832f9f7921c690f27073dd8a3f9e4afef04"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.15/bennugd64-1.0.15-macos-x86_64-shared.tar.gz"
      sha256 "8d3b14bd2ed34bec8ba41e81704689c1be59ea817286f8ae9d236663f89d6d53"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.15/bennugd64-1.0.15-linux-x86_64-shared.tar.gz"
      sha256 "5b8a798581e9619dd7fd690559874c65bacfd424167cbac144b5dfa661555b9d"
    end
  end

  conflicts_with "bennugd64", because: "both install the same binaries"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bgdc"
    bin.write_exec_script libexec/"bgdi"
    bin.write_exec_script libexec/"bgdi-dap"
    bin.write_exec_script libexec/"bgdi-debug"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
  end
end
