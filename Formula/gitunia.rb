# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.23.0/gitunia-0.23.0-osx-arm64.tar.gz"
      sha256 "5c207b81274f60f571e1cbc797a2b94af0f954b00c80bd4931b10ccdeea67fa2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.23.0/gitunia-0.23.0-linux-x64.tar.gz"
      sha256 "9a5939336cd9297d94af1e3fe98999503a3b981a15a52cc83d366d412eeee03a"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.23.0/gitunia-0.23.0-linux-arm64.tar.gz"
      sha256 "54ab3dd16a4e6a05ba18a6a2f185e526866f5e450e0373490522cdb37ef6fcb8"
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
