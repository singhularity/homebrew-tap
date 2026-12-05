class Prexplainer < Formula
  desc "Code explainer and tour generator"
  homepage "https://prexplainer.com"
  version "0.11.7"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.7/prexplainer-v0.11.7-darwin-arm64.tar.gz"
      sha256 "0c380403d5c12cec8cbafac69ac5dc793ef25c36061499eeb9dfbf9b6e79a081"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.7/prexplainer-v0.11.7-darwin-x64.tar.gz"
      sha256 "e3ffe1f2449e68d925740929bbe302dced9dd043837e514ef265f72d1321e7dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.7/prexplainer-v0.11.7-linux-arm64.tar.gz"
      sha256 "79c97033ca82ba2a3d242cee1609a3e646c6892927190497b6b8073a09c643fd"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.7/prexplainer-v0.11.7-linux-amd64.tar.gz"
      sha256 "5ac88a6cb33895916026d61a62a06ca10ac928684b87b54130e83b0bd518748e"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
