class IndiepriseAuth < Formula
  desc "Shared credential and keychain CLI for Indieprise tools"
  homepage "https://indieprise.com"
  version "0.6.5"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.5/indieprise-auth-v0.6.5-darwin-arm64.tar.gz"
      sha256 "f2089b7a05e5c8642ec3907332febe38b9e293ebc950ba90af1ba0203e96799f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.5/indieprise-auth-v0.6.5-darwin-x64.tar.gz"
      sha256 "3eece6afb7cf47ecb0f09a88ad041bcd238beba6d63aab0138cd9b486c3df69e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.5/indieprise-auth-v0.6.5-linux-arm64.tar.gz"
      sha256 "846d8bb763b01b7ce4279ec7e75ca59ce27fb1a92ab2f5a4049b42cbe11e961a"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.5/indieprise-auth-v0.6.5-linux-amd64.tar.gz"
      sha256 "d7b866cb184b070d6062b6e4b7058a42fbbef14994003b6aa1ba9b989e469ed1"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
