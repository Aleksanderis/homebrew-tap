# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.25.0/gitunia-0.25.0-osx-arm64.tar.gz"
      sha256 "ded641f3e3948cc0525d4336d2282d5090d8045395014f29ddcd428f404e8887"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.25.0/gitunia-0.25.0-linux-x64.tar.gz"
      sha256 "72822ba437095cd581ede3525c5ecce960528544efb5b2ee66a922476e96f5bc"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.25.0/gitunia-0.25.0-linux-arm64.tar.gz"
      sha256 "c3fb66eca1d918b2fcc6ff4c4cbe5af993bb18631d0cd22bce3ff61dbaca71e6"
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
