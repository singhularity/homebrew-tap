class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.10.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.10.0/ids-v0.10.0-darwin-arm64.tar.gz"
      sha256 "7dbdc79589ca3bcf225fd1794e6f257cd1e58d5cf3b831cf5743fe925a1cf1d9"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.10.0/ids-v0.10.0-darwin-x64.tar.gz"
      sha256 "77bc858ac353e5eec1576faa97dbe836eb5a0d2f88534db9a2c8e0e0eb91f20c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.10.0/ids-v0.10.0-linux-arm64.tar.gz"
      sha256 "33f12551940c8c24e37426a9ca77db774e3a1d0f78aeb2fe6f0b32391c6443dd"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.10.0/ids-v0.10.0-linux-amd64.tar.gz"
      sha256 "9ec8a5e60a9704968c44e3d5452c350ddfc7c72a37b275a1fcb1b6d9f3bcd5a1"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
