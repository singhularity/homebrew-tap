class IndiepriseAuth < Formula
  desc "Shared credential and keychain CLI for Indieprise tools"
  homepage "https://indieprise.com"
  version "0.6.3"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.3/indieprise-auth-v0.6.3-darwin-arm64.tar.gz"
      sha256 "002e6ca7d2b9517740771d7f1fde7ef64a4c33a4b4f52cefdf3b276cb23dfa08"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.3/indieprise-auth-v0.6.3-darwin-x64.tar.gz"
      sha256 "d03a6d0f9a5f94470e9bf790d1a9d5e68470b13a1decad61a2f2ad9bc6434e28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.3/indieprise-auth-v0.6.3-linux-arm64.tar.gz"
      sha256 "7da47e500b7ed081ff86d6553265eb82d93a470b28ca72cc4c711819bdfba17f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.3/indieprise-auth-v0.6.3-linux-amd64.tar.gz"
      sha256 "466896b050bf08fc97476da2d5ac3de67de8ceb53384c365749d118d6066350c"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
