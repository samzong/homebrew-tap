class Recall < Formula
  desc "Local-first TUI for searching AI coding session history"
  homepage "https://github.com/recall-org/Recall"
  version "1.3.0"
  revision 2

  on_macos do
    on_arm do
      url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-macos-aarch64.tar.gz"
      sha256 "44e85c1983de1897113203b56c454ffc9aedced35898da26c2d1e82d780249ee"
    end
    on_intel do
      url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-macos-x86_64.tar.gz"
      sha256 "664a3eaa27566e40947650468f15a4aedcb17dda41298ad5bffa21e8cde55673"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-linux-aarch64.tar.gz"
      sha256 "36bac05f0e3711993d3a6f0f8a00b8126ba6f4eb9751c103f590373a7903a6ea"
    end
    on_intel do
      url "https://github.com/recall-org/Recall/releases/download/v#{version}/recall-linux-x86_64.tar.gz"
      sha256 "862fc7d93e830d0c7fd6487b321938d83bd76574b823397de864db6e97be6d0d"
    end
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
