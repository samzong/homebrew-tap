# frozen_string_literal: true

class Gofs < Formula
  desc "Lightweight, fast HTTP file server written in Go"
  homepage "https://github.com/samzong/gofs"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/samzong/gofs/releases/download/v#{version}/gofs_Darwin_x86_64.tar.gz"
      sha256 "d231ecd0f1c722a737a139626dacd0ed66a19b3f5199fc94c8fbbb6bfb936765"
    end
    on_arm do
      url "https://github.com/samzong/gofs/releases/download/v#{version}/gofs_Darwin_arm64.tar.gz"
      sha256 "12c262901c8c8f92e836598f465f858197332cb21af15578d0dbf21ba5da941d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/samzong/gofs/releases/download/v#{version}/gofs_Linux_x86_64.tar.gz"
      sha256 "c5d2fd7f02bec396731893c7841097856a41485c9ead4c9b7847eb5a0c05e625"
    end
    on_arm do
      url "https://github.com/samzong/gofs/releases/download/v#{version}/gofs_Linux_arm64.tar.gz"
      sha256 "9fb09f93d77d5c6b2499236b7a428d12102af891b5f58848a70278fb46a6a9a1"
    end
  end

  def install
    bin.install "gofs"
  end

  test do
    system "#{bin}/gofs", "--version"
  end
end
