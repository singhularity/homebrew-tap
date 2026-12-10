class Codescribe < Formula
  desc "Always-on repo watcher, commit journal, and automated code reviewer"
  homepage "https://indieprise.com"
  version "0.2.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.2.0/codescribe-v0.2.0-darwin-arm64.tar.gz"
      sha256 "682bbea33ad2ac8be20943c6599573247c9ae6f2160bcd4019310fe06e315dc0"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.2.0/codescribe-v0.2.0-darwin-x64.tar.gz"
      sha256 "b968a64213a2bd0a2cf9f71767e688fd3f15268f719849864db411a06afc9675"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.2.0/codescribe-v0.2.0-linux-amd64.tar.gz"
      sha256 "94d0c18a484f57d2c8930170204f9f5a454aedc1026e86d771480674646b2962"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
