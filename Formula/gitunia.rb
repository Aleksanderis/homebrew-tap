# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.19.0/gitunia-0.19.0-osx-arm64.tar.gz"
      sha256 "0de99368f4d2ac1437d3efab2d8db96284d2409e0a84a688b363b4d763865752"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.19.0/gitunia-0.19.0-linux-x64.tar.gz"
      sha256 "4be5a61b8449fe459ab7b92805bb8d53175c253a14d5ede76c475e46f361afb8"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.19.0/gitunia-0.19.0-linux-arm64.tar.gz"
      sha256 "37a99a9721689d06e4985a8ac43bf3a36718a86b297576c0418a3c2e4650eda7"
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
