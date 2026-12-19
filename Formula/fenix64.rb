# Generated from packages/fenix64.json (0.84.1, static). See README.md to refresh.
class Fenix64 < Formula
  desc "64-bit Fenix compiler, interpreter and graphics tools for 2D games"
  homepage "https://github.com/humbertodias/Fenix64"
  version "0.84.1"
  license "GPL-2.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/Fenix64/releases/download/0.84.1/fenix-macos-static-0.84.1.zip"
      sha256 "8cd9bad2d533067c73ee83e59f4607f6b6805be75374e4c7f699875fc35bb692"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/humbertodias/Fenix64/releases/download/0.84.1/fenix-linux-static-0.84.1.zip"
      sha256 "36ca785c7e67001fb5ceec3e15f2b732b611f64b25eeb21652efd8008c98a50c"
    end
  end

  conflicts_with "fenix64-shared", because: "both install the same binaries"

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
