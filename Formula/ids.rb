class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.8.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.8.0/ids-v0.8.0-darwin-arm64.tar.gz"
      sha256 "7c777ec8696e99c6b12c89089148da71e6950b0122b893b60fb6314984d5d8e9"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.8.0/ids-v0.8.0-darwin-x64.tar.gz"
      sha256 "bf6c1314b301b7fc9b198862e48dffe0c2fa0503a8769c6d681376056229fb64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.8.0/ids-v0.8.0-linux-arm64.tar.gz"
      sha256 "42f99ccdeed1b7354f0e4af098ccdccafb2b794b43acb56818d25d127ed97f26"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.8.0/ids-v0.8.0-linux-amd64.tar.gz"
      sha256 "de4f333b56a453815fdb7caec0e1c3a8f2cf120253bbc1e0f55a09f89af932aa"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
