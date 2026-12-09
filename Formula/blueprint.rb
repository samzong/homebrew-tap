class Blueprint < Formula
  desc "Agent-native web scaffolding"
  homepage "https://github.com/samzong/blueprint"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-darwin-arm64.tar.gz"
      sha256 "26d2f53cad021aa979c41701dd07992ec4dd06ef5047cae60d78b2205c242bab"
    else
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-darwin-amd64.tar.gz"
      sha256 "1855f900969ea3e7626945417aec922e3e765b3b845bada1d12eb67b9b4f1bbb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-linux-arm64.tar.gz"
      sha256 "89826bbe4aaded968efa82b3aa82cc9baea6e9f43c1ad6aea149a2c74ead5bd4"
    else
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-linux-amd64.tar.gz"
      sha256 "494f2728e196c3aa138ead1bfd7f16b3ac52cc713f5e67d34ad84c4259b10889"
    end
  end

  def install
    bin.install "blueprint"
    bin.install_symlink "blueprint" => "bp"
    generate_completions_from_executable(bin/"blueprint", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blueprint --version")
    assert_match version.to_s, shell_output("#{bin}/bp --version")
  end
end
