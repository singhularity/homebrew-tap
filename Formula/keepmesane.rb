class Keepmesane < Formula
  desc "Multi-agent coding session tracker and approval gateway"
  homepage "https://indieprise.com"
  version "0.5.5"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.5/keepmesane-v0.5.5-darwin-arm64.tar.gz"
      sha256 "ee6d846e74d0704b59676481a0ef39728258949079a25969a24f7ead995316aa"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.5/keepmesane-v0.5.5-darwin-x64.tar.gz"
      sha256 "974142815fa31a2bcaeff5ec6f89f79a0b4ee11bcc0e4715bda0727565c8d5ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.5/keepmesane-v0.5.5-linux-arm64.tar.gz"
      sha256 "25422a91737da04b8ddda169757d683087093c08f26336376c5c8bde212269b3"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.5/keepmesane-v0.5.5-linux-amd64.tar.gz"
      sha256 "45e063c90818895ac32514ca91679275e11e56ac21f7a7cfe0dfadbc2b0af137"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
