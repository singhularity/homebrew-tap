class IntelligenceWarehouse < Formula
  desc "Cross-project intelligence engine — an Obsidian 'brain' vault for Claude & Codex"
  homepage "https://github.com/singhularity/intelligence-warehouse"
  version "0.3.4"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/intelligence-warehouse/v0.3.4/intelligence-warehouse-v0.3.4-darwin-arm64.tar.gz"
      sha256 "9765b3d90f3f5bc2d7d51a8c6c516c83ac2879d2d0fd04fe7a2c76411a9c002c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/intelligence-warehouse/v0.3.4/intelligence-warehouse-v0.3.4-linux-amd64.tar.gz"
      sha256 "5eb370a89f24cec10c4cc402ca86c7e2a5f70c480c85cad6f21c0fdaa37f98fa"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
