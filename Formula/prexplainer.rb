class Prexplainer < Formula
  desc "Code explainer and tour generator"
  homepage "https://prexplainer.com"
  version "0.11.8"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.8/prexplainer-v0.11.8-darwin-arm64.tar.gz"
      sha256 "45b4b77a4093789a8c69a696b8ea42ce5168185acc97f71eaae9a1e4135c0d54"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.8/prexplainer-v0.11.8-darwin-x64.tar.gz"
      sha256 "331dca75eee9757a09d21fa442b311afa7674db62253918fba3391cbd51761da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.8/prexplainer-v0.11.8-linux-arm64.tar.gz"
      sha256 "29decaf19481adebddb79cc6c64b47c89033bc015f6a9f5b3d45956281fa8c0e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.8/prexplainer-v0.11.8-linux-amd64.tar.gz"
      sha256 "8bcd21d98edb786ab118838d71dca5cf0d41ff85779dc8916b0f1609e7f3a09e"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
