# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.22.0/gitunia-0.22.0-osx-arm64.tar.gz"
      sha256 "30bb5760b0fdaa005aaad0fbc63d13d9b2b2a6a35d67cc1242d41f718136ab2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.22.0/gitunia-0.22.0-linux-x64.tar.gz"
      sha256 "46f142993cc8f80f35f9cef913e788135252eb42f4e2f215608b5b2b0e29edb5"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.22.0/gitunia-0.22.0-linux-arm64.tar.gz"
      sha256 "e48018368815458fb6b76823bc1c12e9c35a5e056350da8e9317ced73b6ae37d"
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
