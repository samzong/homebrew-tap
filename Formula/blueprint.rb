class Blueprint < Formula
  desc "Agent-native web scaffolding"
  homepage "https://github.com/samzong/blueprint"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-darwin-arm64.tar.gz"
      sha256 "e027374d28d5767da4a5f7d04a4e371881de71d3fed9626b6d14954eaab4ac38"
    end
    on_intel do
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-darwin-amd64.tar.gz"
      sha256 "d84488b9e7035d867df32078af29d598dfde97cde9cdac2b3c7c406eb868e49d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-linux-arm64.tar.gz"
      sha256 "95ba590a06746086eec39497317adf04b7aabc6d1b92c3d846b6dec12f8c8fd6"
    end
    on_intel do
      url "https://github.com/samzong/blueprint/releases/download/v#{version}/blueprint-v#{version}-linux-amd64.tar.gz"
      sha256 "4cb1ae9f0e9eb74bf32fb42d83f26670e7d1b095d8d1786fc33ddab2bf655eee"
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
