# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.24.1/gitunia-0.24.1-osx-arm64.tar.gz"
      sha256 "d78c6975a70f07a4f2f49dd162fe434fdd09f8ca413a638439ce867258bac937"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.24.1/gitunia-0.24.1-linux-x64.tar.gz"
      sha256 "bd21451fbed9441a0c00b1e5c2cb05ec5274028f5529a1f4909bdb37d7d78772"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.24.1/gitunia-0.24.1-linux-arm64.tar.gz"
      sha256 "79ee12c2afe9bd2f23688e743e016ce1a3411ff9604506735affcc1a0865a232"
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
