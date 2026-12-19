# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.26.0/gitunia-0.26.0-osx-arm64.tar.gz"
      sha256 "e3e3b396bb5c691f159709c15b9f2d1e6f66e7a627e5da26b26502fbdd921bb9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.26.0/gitunia-0.26.0-linux-x64.tar.gz"
      sha256 "5c9f15946cb9ab205959de4fb5b5a6ff9b03f9659eeefbe277226037c11c9e40"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.26.0/gitunia-0.26.0-linux-arm64.tar.gz"
      sha256 "1a8c99a76d0daa08d856e6c15f1a7837ecee204b6b120d540fcd292678b4a185"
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
