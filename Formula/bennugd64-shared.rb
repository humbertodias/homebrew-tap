# Generated from packages/bennugd64.json (1.0.11, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.11"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.11/bennugd64-1.0.11-macos-arm64-shared.tar.gz"
      sha256 "909f508bb230fa05b9afb47b3a011f906b64c950e83924e2a8e4e80db768449c"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.11/bennugd64-1.0.11-macos-x86_64-shared.tar.gz"
      sha256 "be7a4813a49ec6d7692d4c7f7f4f5a1dd2e7756cca80eab36f0a34d78bf5acd9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.11/bennugd64-1.0.11-linux-x86_64-shared.tar.gz"
      sha256 "1b711f2da67700b1b85a895efba85fe0e3903e66399666826faa4ed8137733bf"
    end
  end

  conflicts_with "bennugd64", because: "both install the same binaries"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bgdc"
    bin.write_exec_script libexec/"bgdi"
  end

  test do
    assert_match "BGDC #{version}", shell_output("#{bin}/bgdc --help")
    assert_match "BGDI #{version}", shell_output("#{bin}/bgdi 2>&1", 255)
  end
end
