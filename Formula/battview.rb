class Battview < Formula
  desc "Live battery monitor for macOS terminal"
  homepage "https://github.com/NekoSosu/BattView"
  url "https://github.com/NekoSosu/BattView/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4419451920af4cdac3357f2aa753615d6686daa1c3aaace975a1b9a0076e2764"
  license "MIT"

  depends_on :macos

  def install
    system "make"
    bin.install "battview"
  end

  test do
    system "#{bin}/battview", "ac"
  end
end
