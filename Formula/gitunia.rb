# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.21.1/gitunia-0.21.1-osx-arm64.tar.gz"
      sha256 "ed50eca32cf7719b7fa8316fc4c67aa7265b92e430fd04dd95884ad98336a5e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.21.1/gitunia-0.21.1-linux-x64.tar.gz"
      sha256 "3f9d80cfbd403848466116d65539c7bcf4e7587ef986419769620d931c5b8e36"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.21.1/gitunia-0.21.1-linux-arm64.tar.gz"
      sha256 "128fa5e732921a079e724589e642ec5f9c54b8b7db1ca7d6adf57c205a93fa59"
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
