# Template: scripts/homebrew-formula.sh fills the @...@ placeholders from a release (#945).
# Lives in the tap Aleksanderis/homebrew-tap as Formula/gitunia.rb; install with `brew install aleksanderis/tap/gitunia`.
class Gitunia < Formula
  desc "Keyboard-first terminal Git client (graph, branches, worktrees, vim-style keys)"
  homepage "https://github.com/Aleksanderis/Gitunia"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.17.1/gitunia-0.17.1-osx-arm64.tar.gz"
      sha256 "1a5231ffefff9b8637f7712aad663db05ab61f23dd3a9c06e65168fc5a13eb97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.17.1/gitunia-0.17.1-linux-x64.tar.gz"
      sha256 "aa239da1e075afc36f7fa5e9051eb8655888ad07ce5f78173912754f5606210a"
    end
    on_arm do
      url "https://github.com/Aleksanderis/Gitunia/releases/download/v0.17.1/gitunia-0.17.1-linux-arm64.tar.gz"
      sha256 "fd77112c745770b1cebf2f54d70bf6bc1ec370d359804075c713881f19e99703"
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
