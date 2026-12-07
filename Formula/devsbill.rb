class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.12"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-darwin-arm64.tar.gz"
      sha256 "77a0376ff4665d37ff3a8eda1f1a25e136fd64c57920b657390c5853df245264"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-darwin-x64.tar.gz"
      sha256 "cf5b23e0a21c5f0684f72464fdf7396c5a6383b73852729c8e282134880d07a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-linux-arm64.tar.gz"
      sha256 "061ad0ecba93cf594a72d406b40e1c20e2c51b95e56f1dbb8f2b971a13bb5172"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-linux-amd64.tar.gz"
      sha256 "2ccbf8910eaff5a0f44e12bf5a700d1a4a02c7168b0b064e73e29f670be88e70"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
