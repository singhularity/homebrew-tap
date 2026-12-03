class Prexplainer < Formula
  desc "Code explainer and tour generator"
  homepage "https://prexplainer.com"
  version "0.11.6"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.6/prexplainer-v0.11.6-darwin-arm64.tar.gz"
      sha256 "cd4297b32231367ccb7462bbce6e08b744bdde20831e7cec5dced4d1b735c75c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.6/prexplainer-v0.11.6-darwin-x64.tar.gz"
      sha256 "7d399c7ec23de6fb951322329aa8dc078b4fba279fbfc1d289d30cb7a5a7e132"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.6/prexplainer-v0.11.6-linux-arm64.tar.gz"
      sha256 "5de0072938ed2de4fa5781ec654d96d820d6ad2a636a0eb0c0f5171c17d5758d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.6/prexplainer-v0.11.6-linux-amd64.tar.gz"
      sha256 "77d6c039059441804745e46523f782b5a1d46d79198bdb866a60d0bb10a09a9a"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
