# Generated from packages/fenix64.json (0.84.1, shared). See README.md to refresh.
class Fenix64Shared < Formula
  desc "64-bit Fenix compiler, interpreter and graphics tools for 2D games (shared modules)"
  homepage "https://github.com/humbertodias/Fenix64"
  version "0.84.1"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/Fenix64/releases/download/0.84.1/fenix-macos-shared-0.84.1.zip"
      sha256 "ad57351de6a0fa985832d4d833733e03546319606b1ac9defaaacbff7f1ef50a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/Fenix64/releases/download/0.84.1/fenix-linux-shared-0.84.1.zip"
      sha256 "ca982a438ef001a8aa44f5d02173e8ed0979d1202f162bbef3640b9d5d306ab2"
    end
  end

  conflicts_with "fenix64", because: "both install the same binaries"

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"fxc"
    chmod 0755, libexec/"fxi"
    chmod 0755, libexec/"map"
    chmod 0755, libexec/"fpg"
    bin.write_exec_script libexec/"fxc"
    bin.write_exec_script libexec/"fxi"
    bin.write_exec_script libexec/"map"
    bin.write_exec_script libexec/"fpg"
  end

  test do
    ENV["SDL_VIDEODRIVER"] = "dummy"
    assert_match "FXC #{version}", shell_output("#{bin}/fxc")
    assert_match "FXI #{version}", shell_output("#{bin}/fxi 2>&1", 1)
  end
end
