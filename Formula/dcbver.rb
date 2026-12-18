# Generated from packages/dcbver.json (0.0.2). See README.md to refresh.
class Dcbver < Formula
  desc "Identify game engines and bytecode versions from game files"
  homepage "https://github.com/humbertodias/dcbver"
  version "0.0.2"

  on_macos do
    on_arm do
      url "https://github.com/humbertodias/dcbver/releases/download/v0.0.2/dcbver-macos-arm64.tar.gz"
      sha256 "9eef265b82396f2ad4a43c15a3aee784f7777bf4490ed92f6f8390ee857e348e"
    end
    on_intel do
      url "https://github.com/humbertodias/dcbver/releases/download/v0.0.2/dcbver-macos-x86_64.tar.gz"
      sha256 "3e3a671771bdf29043ef9768beddab073f5ddcc55ba0dbb18eee0385aa4cca32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/humbertodias/dcbver/releases/download/v0.0.2/dcbver-linux-arm64.tar.gz"
      sha256 "24fa70c7db3b9285152dc46647ef97fc012065711528146f47882aa6ba888cb8"
    end
    on_intel do
      url "https://github.com/humbertodias/dcbver/releases/download/v0.0.2/dcbver-linux-x86_64.tar.gz"
      sha256 "d0d344c32449b5ab5947e131a12fb299bfff0e095d7cfe708c3aaa24928c2460"
    end
  end

  def install
    bin.install "dcbver"
  end

  test do
    assert_match "Identify the file and show its version", shell_output("#{bin}/dcbver --help")
  end
end
