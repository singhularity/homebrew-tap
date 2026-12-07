class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.26"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.26/ids-v0.5.26-darwin-arm64.tar.gz"
      sha256 "27874035e26d3f48ebca198848f9e6c4c1ade38439fe77f154369e396c7ae296"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.26/ids-v0.5.26-darwin-x64.tar.gz"
      sha256 "51970a9b9d7c90b7767e59dc2d2230c6fa7e9e2c4756892a1f4c179417a95d2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.26/ids-v0.5.26-linux-arm64.tar.gz"
      sha256 "9043a29436e164413f1e025b585f7dfabb442b811c75a31b1927a9598eb143c1"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.26/ids-v0.5.26-linux-amd64.tar.gz"
      sha256 "cef20b4c23b78a2df3094462a3356d32cdc082ad8606f40437ded78f3024f708"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
