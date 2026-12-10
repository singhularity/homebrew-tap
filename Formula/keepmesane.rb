class Keepmesane < Formula
  desc "Multi-agent coding session tracker and approval gateway"
  homepage "https://indieprise.com"
  version "0.5.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.0/keepmesane-v0.5.0-darwin-arm64.tar.gz"
      sha256 "d26ed745f57784eea8a24d203411ad4b60cde46d0699bfc5c7f4192c56493258"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.0/keepmesane-v0.5.0-darwin-x64.tar.gz"
      sha256 "4d3b8d0741e5ca0271097d28849f3bf181bbb2596ad460c512968235b0c924f8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.0/keepmesane-v0.5.0-linux-amd64.tar.gz"
      sha256 "0624dd385ea83c634f593fddc37e9a700c941cc95b3fe1c956c5149ad394a65a"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
