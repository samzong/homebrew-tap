class Blueprint < Formula
  desc "Agent-native web scaffolding"
  homepage "https://github.com/samzong/blueprint"
  version "0.3.0"
  url "https://github.com/samzong/blueprint/releases/download/v#{version}/samzong-blueprint-#{version}.tgz"
  sha256 "28eadcf8b1af8297b219d8189cdd20bf3d1fdaccdc98ccfe419430ec3f0ef7e3"
  license "MIT"

  depends_on "cloudflare-wrangler"
  depends_on "gofs"
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blueprint --version")
  end
end
