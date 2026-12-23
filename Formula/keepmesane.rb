class Keepmesane < Formula
  desc "Multi-agent coding session tracker and approval gateway"
  homepage "https://indieprise.com"
  version "0.5.3"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.3/keepmesane-v0.5.3-darwin-arm64.tar.gz"
      sha256 "d82db57cf89143c4cb77b7729beaf9f4fc3a18dbc6c3c1831cea9e9a4492c7a7"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.3/keepmesane-v0.5.3-darwin-x64.tar.gz"
      sha256 "c0dc017723b8c0f6e28ed6995f6fe84265e4a667366e16b9a759f6bb69c65901"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.3/keepmesane-v0.5.3-linux-arm64.tar.gz"
      sha256 "51af0b5b2c1b228e820d9e0202fea69796c27cacabc482dda54ad941d8a2bff1"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.5.3/keepmesane-v0.5.3-linux-amd64.tar.gz"
      sha256 "38fe7d3aceefdd31e15f393485a98f4accba4a3108cd65eab9afcb72fda3f1ac"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
