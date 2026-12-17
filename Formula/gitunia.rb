# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.21.0/gitunia-0.21.0-osx-arm64.tar.gz"
      sha256 "1c7e1a9059f45ef627e4dc99a68844cde42397ed0e429c719013056f463abb32"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.21.0/gitunia-0.21.0-linux-x64.tar.gz"
      sha256 "cc24596573c44bbb5d5ade0751ee61004e914f13582c91fa172e77edbef8bb81"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.21.0/gitunia-0.21.0-linux-arm64.tar.gz"
      sha256 "7ed787e8636b115d5c5c960ecfa33f3051cfc657b64d300e009a3b66087d59bc"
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
