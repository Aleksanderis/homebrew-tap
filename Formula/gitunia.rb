# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.20.0/gitunia-0.20.0-osx-arm64.tar.gz"
      sha256 "117b2711db173a706ad670fc4f4d47717174b57e5b3f77faa9cccf48271f757f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.20.0/gitunia-0.20.0-linux-x64.tar.gz"
      sha256 "bb6d7dde3bb553f852f5122c11e8b77ff51868b61094bd4629755e982b15de00"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.20.0/gitunia-0.20.0-linux-arm64.tar.gz"
      sha256 "c41e4fc574c2a6b052a18ed19632b726d0cafea4f7fc4667c7f049057b42306e"
    end
  end

  depends_on "git"

  def install
    bin.install "gitunia"
  end

  def caveats
    <<~EOS
      The macOS binary is not signed or notarised. If macOS blocks it, run:
        xattr -d com.apple.quarantine "$(which gitunia)"
    EOS
  end

  test do
    assert_match "gitunia #{version}", shell_output("#{bin}/gitunia --version")
  end
end
