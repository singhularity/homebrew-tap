class Prexplainer < Formula
  desc "Narrated PR and code walkthrough generator"
  homepage "https://prexplainer.indieprise.com"
  version "0.13.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.0/prexplainer-v0.13.0-darwin-arm64.tar.gz"
      sha256 "02baacd627fb260c35c9c4512651eef9cb7332b111a80f51a3d3894d23d3bc31"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.0/prexplainer-v0.13.0-darwin-x64.tar.gz"
      sha256 "b87d9efde9608151423757a24e3c2054f8530048e2ed244cfadf2d204e211920"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.13.0/prexplainer-v0.13.0-linux-amd64.tar.gz"
      sha256 "00ae55b990fb52fbcaf563885cf14808b1431bd0015af3339196ef8a5b9efa4d"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
