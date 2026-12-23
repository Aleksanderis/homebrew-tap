# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.3/gitunia-0.28.3-osx-arm64.tar.gz"
      sha256 "ac6239a83fa7aae42c855b92e07407b1e0fb541a0c78b230e18d7dfbb6893574"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.3/gitunia-0.28.3-linux-x64.tar.gz"
      sha256 "0512063931d04f3e7ecc9c5d8003612bb15831ee885fccecf277274cdf8c82ef"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.3/gitunia-0.28.3-linux-arm64.tar.gz"
      sha256 "b9f341a14fec5ca574b7bf6f0fa838aada5f9cc486f4ed6a7185f8ff03aade48"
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
