# Generated from packages/bennugd64.json (1.0.19, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.19"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.19/bennugd64-1.0.19-macos-arm64-static.tar.gz"
      sha256 "8b92bc93a166eef50d446d02c0b5b84a286afd63f21bb3208c9d2e3ae4fa1072"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.19/bennugd64-1.0.19-macos-x86_64-static.tar.gz"
      sha256 "eeaa7db2e3819bf382b54d550f33b7d4303d980a2dadde45b1d6955dd233c795"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.19/bennugd64-1.0.19-linux-x86_64-static.tar.gz"
      sha256 "c61194d8ea56365830db7e59a31b4723d629ea9750ce20874b4434c39161d4d8"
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
