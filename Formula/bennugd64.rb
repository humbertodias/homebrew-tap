# Generated from packages/bennugd64.json (1.0.16, static). See README.md to refresh.
class Bennugd64 < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.16"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.16/bennugd64-1.0.16-macos-arm64-static.tar.gz"
      sha256 "ac6cc79e55d6a8cbddd8648c1ac12ee7a22c5a6611998dd5f7e03136f32c77d7"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.16/bennugd64-1.0.16-macos-x86_64-static.tar.gz"
      sha256 "a5281e5659b076b274058c40a76fc292dba63a7bf167481d9fe6cf31b329ea5f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.16/bennugd64-1.0.16-linux-x86_64-static.tar.gz"
      sha256 "ba16aabdae991b9a126b50dd2595c1f54a1a7febf85cbb849572504ebd1bc460"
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
