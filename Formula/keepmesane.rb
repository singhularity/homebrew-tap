class Keepmesane < Formula
  desc "Multi-agent coding session tracker and approval gateway"
  homepage "https://indieprise.com"
  version "0.5.4"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.4/keepmesane-v0.5.4-darwin-arm64.tar.gz"
      sha256 "db70276ecb36892b1fe8d81f9e613c435ac9938453d53da64b95e7dc2081241f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.4/keepmesane-v0.5.4-darwin-x64.tar.gz"
      sha256 "ccce13d0a80ee2a306b3f34869a5e126fa69272de954f35bca5c8e750d23d4a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.4/keepmesane-v0.5.4-linux-arm64.tar.gz"
      sha256 "8c800a74c4047153d55e311c08144eefd9884416af7dd495c6e762dd6d6ac596"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.4/keepmesane-v0.5.4-linux-amd64.tar.gz"
      sha256 "0ced515afcce072e2be30dc839093631250615d712235d266475d4d941dbcf95"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
