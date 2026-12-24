# Generated from packages/bennugd64.json (1.0.17, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.17"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.17/bennugd64-1.0.17-macos-arm64-shared.tar.gz"
      sha256 "affa98a4b98b64fea518220250bdca9d7d5d349773ee39bb521bc466a2a51e76"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.17/bennugd64-1.0.17-macos-x86_64-shared.tar.gz"
      sha256 "b9e3e8d49d39ddb217506f1cbfbf4df7bf8d9e015d6237457a7c7b6f92825030"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.17/bennugd64-1.0.17-linux-x86_64-shared.tar.gz"
      sha256 "455717e74c45d6c01c56efdfc6ac8cea474b48086ab1fc29a0681cf058bcda5c"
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
