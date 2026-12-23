class Recall < Formula
  desc "Local-first TUI for searching AI coding session history"
  homepage "https://github.com/recall-org/Recall"
  version "1.2.0"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-macos-aarch64.tar.gz"
      sha256 "d1d7f46a0c69104d1fa20fa2fadb31c15c4ad438e63aa25b505308d46a2a3201"
    else
      url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-macos-x86_64.tar.gz"
      sha256 "1735dc0f51e2becb3d289e76149e8170657aa57510e0045e3151cae017b09274"
    end
  end

  on_linux do
    url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-linux-x86_64.tar.gz"
    sha256 "f4c190da1eaf86795de2c47094f6533183d03c730ccbb7078803c7632dddf011"
  end

  def install
    bin.install "recall"
  end

  def caveats
    "rx is now installed separately: brew install samzong/tap/rx"
  end

  test do
    system "#{bin}/recall", "--version"
  end
end
