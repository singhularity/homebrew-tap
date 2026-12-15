class IndiepriseAuth < Formula
  desc "Shared credential and keychain CLI for Indieprise tools"
  homepage "https://indieprise.com"
  version "0.6.4"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.4/indieprise-auth-v0.6.4-darwin-arm64.tar.gz"
      sha256 "da6e9c9d132ed190e72d2602a262a4e67d6e598c6af8f0d2f462a199884ab52f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.4/indieprise-auth-v0.6.4-darwin-x64.tar.gz"
      sha256 "e725e680934b984f0c68c82a54ac7e40033817cddb8c2c2941efa1456318cdcd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.4/indieprise-auth-v0.6.4-linux-arm64.tar.gz"
      sha256 "065467d3716945a46e575fca3e5a9a13d9f2fe2fb4a05242542190818c16f195"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.4/indieprise-auth-v0.6.4-linux-amd64.tar.gz"
      sha256 "69c0e01329daaf238991d7f4304b4014ef488370a67f4a196bca236af459806d"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
