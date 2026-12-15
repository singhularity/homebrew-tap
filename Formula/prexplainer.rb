class Prexplainer < Formula
  desc "Narrated PR and code walkthrough generator"
  homepage "https://prexplainer.indieprise.com"
  version "0.13.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.1/prexplainer-v0.13.1-darwin-arm64.tar.gz"
      sha256 "9e3fb9cbc00ec23ef77f6afaa600304513068228faf4026aacd5739a13bd7f95"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.1/prexplainer-v0.13.1-darwin-x64.tar.gz"
      sha256 "0198ccb4efe9a313fe7ed5ba118e1ddca2dbb5110b04690afb2cc6e8781360d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.1/prexplainer-v0.13.1-linux-arm64.tar.gz"
      sha256 "8adddaa48e11791e64ce74693e01f4d5646fe0ebf9574db89020c804a96aef86"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.1/prexplainer-v0.13.1-linux-amd64.tar.gz"
      sha256 "0d2ede0c6f73a29f5d6173eb151de59a61b95b43c2e5b9466023760579313466"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
