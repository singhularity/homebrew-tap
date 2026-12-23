class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.17.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.1/ids-v0.17.1-darwin-arm64.tar.gz"
      sha256 "334521f282d9ef839cc249c3cd22dd464f92f08dfbeb50b713a47d7e84241795"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.1/ids-v0.17.1-darwin-x64.tar.gz"
      sha256 "db47e4952c5a26aa82d1847f05b5cdaa5e61586c3f6c5300713e943b4c08ffb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.1/ids-v0.17.1-linux-arm64.tar.gz"
      sha256 "9674eba1701e1e71f26407b566c17492994156be6f9a87f9a3603a348db5b50f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.1/ids-v0.17.1-linux-amd64.tar.gz"
      sha256 "a763782b8168d527b2c8d4a52a1fb96605d206af73254069ac59c838a7fc21d6"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
