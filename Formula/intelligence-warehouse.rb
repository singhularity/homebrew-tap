class IntelligenceWarehouse < Formula
  desc "Cross-project intelligence engine — an Obsidian 'brain' vault for Claude & Codex"
  homepage "https://github.com/singhularity/intelligence-warehouse"
  version "0.3.2"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/intelligence-warehouse/v0.3.2/intelligence-warehouse-v0.3.2-darwin-arm64.tar.gz"
      sha256 "7eddfc3c9d2a6f9f87c1b0fe06953e3ad2acc286a6ed83cc05754bb0822bd16b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/intelligence-warehouse/v0.3.2/intelligence-warehouse-v0.3.2-linux-amd64.tar.gz"
      sha256 "5d3d2bf969ab00ad20acb27060ac22b0949657767861eb5341f0db26faa3f653"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
