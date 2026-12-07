class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.24"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.24/ids-v0.5.24-darwin-arm64.tar.gz"
      sha256 "f16d25d3e7c2ee77556d28806dda1fb226f1d8f261efb7274f792854fcd69b1f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.24/ids-v0.5.24-darwin-x64.tar.gz"
      sha256 "f72a89194c25a9c2a29caa20cdf1367c2877bb90ee0852a8f81d6108719337a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.24/ids-v0.5.24-linux-arm64.tar.gz"
      sha256 "998b739c07fa1791778dbc3cd7ab71656a33524e8ab8cc074df628ef2a7971ab"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.24/ids-v0.5.24-linux-amd64.tar.gz"
      sha256 "270204038d7e9148a27078bab072a43bd171ca383e8f26411ce9e0217a95b3dc"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
