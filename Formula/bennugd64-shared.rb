# Generated from packages/bennugd64.json (1.0.12, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.12"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.12/bennugd64-1.0.12-macos-arm64-shared.tar.gz"
      sha256 "36e3603dccb95d237f735d128bd0f2ccdd9ede199cc3dd859a6615cb11901a94"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.12/bennugd64-1.0.12-macos-x86_64-shared.tar.gz"
      sha256 "a44d9b0318513a4ed19d6caaa41803ac5615ac0a15f7bb3cf2b483acca94986d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.12/bennugd64-1.0.12-linux-x86_64-shared.tar.gz"
      sha256 "2c39228af7f115dacaa07d7f181d96a57d6b99373a8d77606a7daf6bb900cfeb"
    end
  end

  conflicts_with "bennugd64", because: "both install the same binaries"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bgdc"
    bin.write_exec_script libexec/"bgdi"
    bin.write_exec_script libexec/"bgdi-dap"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
  end
end
