class Nyaawn < Formula
  desc "Pixel-art cat at the bottom of the screen for each Claude Code session"
  homepage "https://github.com/ma-chisuke/nyaawn"
  url "https://github.com/ma-chisuke/nyaawn/releases/download/v0.1.0/nyaawn-macos.tar.gz"
  version "0.1.0"
  sha256 "5d774b985e469108e67a0c1bed0482260f57e6ac353ec10ea6cf4810206a8b7f"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "nyaawn"
  end

  def caveats
    <<~EOS
      To start the app, start it at each login, and connect Claude Code, run:
        nyaawn install
      The app and the hooks run a copy that this command makes. Run it again after each upgrade.
      Before you uninstall the formula, run:
        nyaawn uninstall
    EOS
  end

  test do
    assert_equal "nyaawn #{version}", shell_output("#{bin}/nyaawn --version").strip
  end
end
