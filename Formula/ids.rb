class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.16.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.16.0/ids-v0.16.0-darwin-arm64.tar.gz"
      sha256 "f50560ceda2aae75c47c2d022add42810c036870235f989cc78128208a57a1d1"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.16.0/ids-v0.16.0-darwin-x64.tar.gz"
      sha256 "8a40ba647849d2d038a81bec7620b790822d459730bf9e23312cb00d5f788732"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.16.0/ids-v0.16.0-linux-arm64.tar.gz"
      sha256 "97b5d09b9caeec912ba907d04c995e035f65ffa1fa984ad34809b5c32607ee72"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.16.0/ids-v0.16.0-linux-amd64.tar.gz"
      sha256 "523c6a904b3901c5fb2231bb0433e5a6d4bbc4a4fa1a6b97d8ee642ab142139a"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
