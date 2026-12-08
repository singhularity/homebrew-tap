class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.9.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.9.0/ids-v0.9.0-darwin-arm64.tar.gz"
      sha256 "f088fca7c281136933eb929994fa5a7f9ac278d47ea760e2659ebb74b7aaeecf"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.9.0/ids-v0.9.0-darwin-x64.tar.gz"
      sha256 "19020579f512e7a4ec4987b4c8068c9dcbf2da2be3888f93f8d2f904e47fe682"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.9.0/ids-v0.9.0-linux-arm64.tar.gz"
      sha256 "2216230bdfb3af40fa3455fd6f277144148e590c592f50bb2cbfcc2560d73d68"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.9.0/ids-v0.9.0-linux-amd64.tar.gz"
      sha256 "526bf01d29513197408943d2b0a547606a6dbf0f623497c85a729fac5e17752e"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
