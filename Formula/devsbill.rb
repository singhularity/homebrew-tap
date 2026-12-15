class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.indieprise.com"
  version "0.6.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.1/devsbill-v0.6.1-darwin-arm64.tar.gz"
      sha256 "2864bc99bb8c983a3c5678aaefa3cda1b566df06ee3d7963770d15fa15bc611c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.1/devsbill-v0.6.1-darwin-x64.tar.gz"
      sha256 "a4ef79cf62910c21cf018ec9a1d9df1362836ec09e01ade1fd4d81c8f4f4030d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.1/devsbill-v0.6.1-linux-arm64.tar.gz"
      sha256 "658a2f579928b08b0f68cc8af072b6b21cc5061ee244d6076cf98635f42e728d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.1/devsbill-v0.6.1-linux-amd64.tar.gz"
      sha256 "d2040e720759bddf509ef92528e3c99be2a26bc0f443cff986b48f283ff3ee43"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
