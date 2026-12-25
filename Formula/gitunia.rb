# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.5/gitunia-0.28.5-osx-arm64.tar.gz"
      sha256 "19528a2528e16db28f9e3d9a3ea6675f85e7226cb29bc77fb7296e66ec89111e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.5/gitunia-0.28.5-linux-x64.tar.gz"
      sha256 "453917db5fc951a3a0fcbaf828a76f73b78ddbe0b7b98b7b3a7cb9c317dd994d"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.28.5/gitunia-0.28.5-linux-arm64.tar.gz"
      sha256 "9061831f9bdaeceb0e900bab85dacd1d7a0a6df4eb1c1a7617c5c993d844e031"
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
