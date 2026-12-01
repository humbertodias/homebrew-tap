# Generated from packages/bennugd64.json (1.0.6, shared). See README.md to refresh.
class Bennugd64Shared < Formula
  desc "64-bit fork of the BennuGD compiler and interpreter (shared modules)"
  homepage "https://github.com/humbertodias/BennuGD64"
  version "1.0.6"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.6/bennugd64-1.0.6-macos-arm64-shared.tar.gz"
      sha256 "aac6859dbcdb50c33883569b72c06dbe3a1ff69216f295d9ae4fc431a70ae022"
    end
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.6/bennugd64-1.0.6-macos-x86_64-shared.tar.gz"
      sha256 "d47432b80cab9340e8ca5355e8a94cb39944be4b4f2b11920dca4b08ceb720a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/BennuGD64/releases/download/1.0.6/bennugd64-1.0.6-linux-x86_64-shared.tar.gz"
      sha256 "9d37735eb863f75047c33e6aa63a71c6c8d3e0924cd4268b99c123871bccc96c"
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
