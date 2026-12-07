class IntelligenceWarehouse < Formula
  desc "Cross-project intelligence engine — an Obsidian 'brain' vault for Claude & Codex"
  homepage "https://github.com/singhularity/intelligence-warehouse"
  version "0.3.3"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/intelligence-warehouse/v0.3.3/intelligence-warehouse-v0.3.3-darwin-arm64.tar.gz"
      sha256 "13f111aa2c2f51b5bd7cd2c9bce6aff055b19e836eca841eef7d9138e8c167ab"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/intelligence-warehouse/v0.3.3/intelligence-warehouse-v0.3.3-linux-amd64.tar.gz"
      sha256 "a445cf2182c0c83980e43af027532d636d8f99df572a50561b70b330c0c9ad87"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
