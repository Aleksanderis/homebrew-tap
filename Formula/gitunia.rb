# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.4/gitunia-0.28.4-osx-arm64.tar.gz"
      sha256 "7a2f35f41093165b17f937361e6d8592b021c9fc538b1b8c9a83b6571ba00316"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.4/gitunia-0.28.4-linux-x64.tar.gz"
      sha256 "72e4de3665f61d706940273cd64a5f2861e26b9852c029791b2722a63a58a2e2"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.4/gitunia-0.28.4-linux-arm64.tar.gz"
      sha256 "0aebbfb48dca0644fa679fcc4cf624d0ca9bc8a812fe1536eafe8fbbfeaa7dbc"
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
