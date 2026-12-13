# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.18.1/gitunia-0.18.1-osx-arm64.tar.gz"
      sha256 "d334fd4a2295749e228ea6a18b899bc3e20fc89b325a520e0a512ced71a0d866"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.18.1/gitunia-0.18.1-linux-x64.tar.gz"
      sha256 "692ee71002eb0737c417079243e1e6551b1a7ed3b02e55e403da22f54cfeef3f"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.18.1/gitunia-0.18.1-linux-arm64.tar.gz"
      sha256 "4bf53c33b9b88313edc63bc226a703a46b0f9c2daf54adb6625d410a04e52948"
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
