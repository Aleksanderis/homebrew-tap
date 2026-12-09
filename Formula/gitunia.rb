# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.18.0/gitunia-0.18.0-osx-arm64.tar.gz"
      sha256 "3121b9f6077b6643a1cd98c0b16024be2d6e7badb210f7da36c9d18747debcb2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.18.0/gitunia-0.18.0-linux-x64.tar.gz"
      sha256 "872a0f46548222d5840258c161c75359e2d1865e1b0606a3f8ed924d88196d31"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.18.0/gitunia-0.18.0-linux-arm64.tar.gz"
      sha256 "70848995938568759674b1f6b5e7913969db5d7cfaed6e38dc83e3970d6f0c15"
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
