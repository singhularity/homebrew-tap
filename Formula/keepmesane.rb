class Keepmesane < Formula
  desc "Multi-agent coding session tracker and approval gateway"
  homepage "https://indieprise.com"
  version "0.5.1"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.1/keepmesane-v0.5.1-darwin-arm64.tar.gz"
      sha256 "a1dce37e7da78bde7fc68d330f983b015db59bb88f2212cfa6450fb1beb0e7dc"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.1/keepmesane-v0.5.1-darwin-x64.tar.gz"
      sha256 "ade888c038ea9ff585b0183bbe79669f95601534ccf5275cd72ee427ef9bca62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.1/keepmesane-v0.5.1-linux-arm64.tar.gz"
      sha256 "7b1b2a3700b64c7fb1cacc69befc9de1445c4b5d38f3acd14da97c580d1b8105"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.1/keepmesane-v0.5.1-linux-amd64.tar.gz"
      sha256 "ec7cb852683a203b23e976d514e53a18b4cf010578ca3889f802eea71cd0a478"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
