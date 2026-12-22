# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.1/gitunia-0.28.1-osx-arm64.tar.gz"
      sha256 "a2f6e1015a8cc9e1e549ae63c602cecdb632a9ed58271013d9911ab8d9c19169"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.1/gitunia-0.28.1-linux-x64.tar.gz"
      sha256 "b1714f1bffff2955c90f9a1b53fbc0271cf0fddd151d4ad319511ad4eea35643"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.1/gitunia-0.28.1-linux-arm64.tar.gz"
      sha256 "4f228a6f42a674f37a1b6a6ba26ff8ca0d4a9ab7ad0fd02bc6a65dab171be08f"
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
