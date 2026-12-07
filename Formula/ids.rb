class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.20"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.20/ids-v0.5.20-darwin-arm64.tar.gz"
      sha256 "06a964d57181ec6d8e8267adc927b9c707eb32ac19b49b1265f387a07c859d8f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.20/ids-v0.5.20-darwin-x64.tar.gz"
      sha256 "be653245bab6eed451e63ef9777a529b27350ab210db65810569b2f6dede6237"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.20/ids-v0.5.20-linux-arm64.tar.gz"
      sha256 "12c56eda2515e4d5e3f82a85252156d68b6ca01f837f40d07ecaef28afcd1a26"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.20/ids-v0.5.20-linux-amd64.tar.gz"
      sha256 "c09dc26e34d4b26dab23ac1862041a6dbf8f4c212f7eceffab3b7b76b4c78509"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
