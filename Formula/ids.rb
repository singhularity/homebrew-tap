class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.19"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.19/ids-v0.5.19-darwin-arm64.tar.gz"
      sha256 "cb85fc921df0c897273b632086e3074d2d4307a531b47abbb906523f4e066a0c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.19/ids-v0.5.19-darwin-x64.tar.gz"
      sha256 "71b26c9d7585309216add65e641de8d193bf216af8a5d90abbe30b3c6199de0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.19/ids-v0.5.19-linux-arm64.tar.gz"
      sha256 "5dc059bb255543b0fdce5ffc4a3edfe5e5f94677c9ecc064cb1bde27bd8f760d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.19/ids-v0.5.19-linux-amd64.tar.gz"
      sha256 "8897ba036cc9fad639be43926934628e1ae385cdf03edc59741307603cdf9f5d"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
