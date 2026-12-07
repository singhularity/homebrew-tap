class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.16"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.16/ids-v0.5.16-darwin-arm64.tar.gz"
      sha256 "c9c0714e748e0b76806c51aaff4cecc15a29cf9d64f67f8607a3878eda57200a"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.16/ids-v0.5.16-darwin-x64.tar.gz"
      sha256 "b534a0f1dca066b9a012aebb196cb3ce5e6e87f0195f4814ceb27a8ef408ea1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.16/ids-v0.5.16-linux-arm64.tar.gz"
      sha256 "2a14872ce326545711dd9e15a567b5c72bcc5a3cfa416a684a7a79572bd480a1"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.16/ids-v0.5.16-linux-amd64.tar.gz"
      sha256 "aa02aec4ba29a17f904a757d8995a963c7c105eeb1dc03ee8bd2a34777491c45"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
