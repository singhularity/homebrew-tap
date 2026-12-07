class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.25"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.25/ids-v0.5.25-darwin-arm64.tar.gz"
      sha256 "192a20bc9894156bcee2a206a26a1be451986ac43ff36fc496b277e6d2ae09d8"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.25/ids-v0.5.25-darwin-x64.tar.gz"
      sha256 "1d4a0bfc7970fa086d08f0f27e523ca7feffc634837e816db1052370a97459a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.25/ids-v0.5.25-linux-arm64.tar.gz"
      sha256 "261d3dbae338c01540d129f1e7715fb3fb6f33baab66e7079b1ef0ca049b58be"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.25/ids-v0.5.25-linux-amd64.tar.gz"
      sha256 "62c6a4aaaa786ac23e1f00bf817fb3b85e932e253d4a14d7e4660d94922a26ba"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
