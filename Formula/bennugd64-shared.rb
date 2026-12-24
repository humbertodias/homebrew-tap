# Generated from packages/bennugd64.json (1.0.19, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.19"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.19/bennugd64-1.0.19-macos-arm64-shared.tar.gz"
      sha256 "72a2687bb43ccf53dc6634931b1223a764312479954ef64be92f68f4efab0877"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.19/bennugd64-1.0.19-macos-x86_64-shared.tar.gz"
      sha256 "0bdeef9d62d4e341466ea44a1f20df08c7d2c640bb8138f437714cbc6e5d52c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.19/bennugd64-1.0.19-linux-x86_64-shared.tar.gz"
      sha256 "7c43ccc988b0207bebfd482ad14e020f72580a3b7159845152cd2d68ba3d3c21"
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
