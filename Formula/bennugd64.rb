# Generated from packages/bennugd64.json (1.0.17, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.17"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.17/bennugd64-1.0.17-macos-arm64-static.tar.gz"
      sha256 "1abacf7b9d7fb3f662a54252108b7121bdbdb9a990804e1a265e72bfac22df3e"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.17/bennugd64-1.0.17-macos-x86_64-static.tar.gz"
      sha256 "ed378c613e67ec23a269f7d2e5ee2499f087c6089e09dbfe0636a793f6da351f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.17/bennugd64-1.0.17-linux-x86_64-static.tar.gz"
      sha256 "dece4244986428f8bfde8a8cdd89c019cdf4e45da97dd8136e87a8183a1344f4"
    end
  end

  conflicts_with "bennugd64-shared", because: "both install the same binaries"

  def install
    bin.install "bgdc"
    bin.install "bgdi"
    bin.install "bgdi-dap"
    bin.install "bgdi-debug"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
    assert_match "Usage: bgdi-dap", shell_output("#{bin}/bgdi-dap --help")
  end
end
