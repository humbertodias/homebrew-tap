# Generated from packages/bennugd64.json (1.0.16, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.16"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.16/bennugd64-1.0.16-macos-arm64-shared.tar.gz"
      sha256 "316046e1ead97e1bd914115e779a8e5868de0ace8b4f8410f515b19adf6b5a1c"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.16/bennugd64-1.0.16-macos-x86_64-shared.tar.gz"
      sha256 "623b726d4f4572bfc4506f20748cd96386f99eee5d077924f62150a18ebc689a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.16/bennugd64-1.0.16-linux-x86_64-shared.tar.gz"
      sha256 "052b17b290976c3739c078425617583eca8729f3fbb1f109656c624e14dba547"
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
