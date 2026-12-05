class Keepmesane < Formula
  desc "Claude Code session manager"
  homepage "https://indieprise.com"
  version "0.4.12"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.12/keepmesane-v0.4.12-darwin-arm64.tar.gz"
      sha256 "0a38fffb4d9a9350208d9c9533fdd3420397519024a44281f2da8e6e096fb001"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.12/keepmesane-v0.4.12-darwin-x64.tar.gz"
      sha256 "1b604c5bf3f15d2345cc52bb9db6b19a0a4df38d712b6890536f75d0ad111db1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.12/keepmesane-v0.4.12-linux-arm64.tar.gz"
      sha256 "c2e18cc2eb7b131b59f16875ec130e7b08408a45a4a255d1a6fc008381823c2f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.12/keepmesane-v0.4.12-linux-amd64.tar.gz"
      sha256 "e10a0de205e258fa04ae8873602c37e835ea86d69aff5fb8d37973527aaf7394"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
