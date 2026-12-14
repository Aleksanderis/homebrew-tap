# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.20.1/gitunia-0.20.1-osx-arm64.tar.gz"
      sha256 "083bae993770fe2abd17a0053ed13d469abdfecb984788e49ebf8099fbd1cb02"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.20.1/gitunia-0.20.1-linux-x64.tar.gz"
      sha256 "ab148cd084cd75ac448fe0b1ac771cfb1bec2907abc3484aba23d5e89f038c07"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.20.1/gitunia-0.20.1-linux-arm64.tar.gz"
      sha256 "d6e739d54781dc6ebe48890d5dcebd9e2d55f27b26e1bfaef1f78a7c6af028c6"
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
