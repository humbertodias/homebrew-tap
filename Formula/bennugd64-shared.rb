# Generated from packages/bennugd64.json (1.0.18, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.18"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.18/bennugd64-1.0.18-macos-arm64-shared.tar.gz"
      sha256 "f1665c76b066e0d86d5cad2334608f2a38ddec96604f8c4635f7a4dbcd4b9d0d"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.18/bennugd64-1.0.18-macos-x86_64-shared.tar.gz"
      sha256 "6ec3b86025ba4083de0db339b6d89080c139a1f7444cc6dcdd4a07eb133d7df1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.18/bennugd64-1.0.18-linux-x86_64-shared.tar.gz"
      sha256 "a0e4a6a54f48fc515d00514109bd8859739010aeb798c813a96fd64e96e8b6b8"
    end
  end

  conflicts_with "bennugd64", because: "both install the same binaries"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bgdc"
    bin.write_exec_script libexec/"bgdi"
    bin.write_exec_script libexec/"bgdi-dap"
    bin.write_exec_script libexec/"bgdi-debug"
    bin.write_exec_script libexec/"bgdc-lsp"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
    assert_match "Usage: bgdc-lsp", shell_output("#{bin}/bgdc-lsp --help")
  end
end
