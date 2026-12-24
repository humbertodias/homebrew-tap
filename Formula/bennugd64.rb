# Generated from packages/bennugd64.json (1.0.18, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.18"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.18/bennugd64-1.0.18-macos-arm64-static.tar.gz"
      sha256 "0aea2f57993cdba2b8dd6019503c06b4e50fd961904d3068349dfecc3fabde73"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.18/bennugd64-1.0.18-macos-x86_64-static.tar.gz"
      sha256 "82b1fe73471975c31e042ec840b4bd88aaa617ac47c0b23415651d24781f300e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.18/bennugd64-1.0.18-linux-x86_64-static.tar.gz"
      sha256 "487dc4f1baf709acfe999786598a25b243b4af8d25950001749faa971155b8a6"
    end
  end

  conflicts_with "bennugd64-shared", because: "both install the same binaries"

  def install
    bin.install "bgdc"
    bin.install "bgdi"
    bin.install "bgdi-dap"
    bin.install "bgdi-debug"
    bin.install "bgdc-lsp"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
    assert_match "Usage: bgdc-lsp", shell_output("#{bin}/bgdc-lsp --help")
  end
end
