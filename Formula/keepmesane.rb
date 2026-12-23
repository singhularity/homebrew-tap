class Keepmesane < Formula
  desc "Multi-agent coding session tracker and approval gateway"
  homepage "https://indieprise.com"
  version "0.5.2"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.2/keepmesane-v0.5.2-darwin-arm64.tar.gz"
      sha256 "8afd93a5462c46f56284ed7ecd6c2ee8ba0d8e06bda8e7e6bad1cbffd150eb9d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.2/keepmesane-v0.5.2-darwin-x64.tar.gz"
      sha256 "af7d0b896e03f64d2c86a6d2ddef7132c9a7967456fe77857a1299b063fa8df1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.2/keepmesane-v0.5.2-linux-arm64.tar.gz"
      sha256 "94d2c2dade824ff7ca0499bca571732baf60db05a1f93f03d8abbdc5670008fe"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.2/keepmesane-v0.5.2-linux-amd64.tar.gz"
      sha256 "197ed10fb5669e119a929b7827680a429a26b5c5b68251eb45204c0820b9a0eb"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
