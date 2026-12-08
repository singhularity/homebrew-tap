class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.11.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.11.0/ids-v0.11.0-darwin-arm64.tar.gz"
      sha256 "d286cb292a3c823761ca7c47414d7dc5bf98c8f3a6114f3c02a4a8afc283218d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.11.0/ids-v0.11.0-darwin-x64.tar.gz"
      sha256 "2f8a595bf044eff099d507086abfc02546a5b7349bc883d3f66d9de6897403e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.11.0/ids-v0.11.0-linux-arm64.tar.gz"
      sha256 "650ed76c9486e4427acc2785210ccaa6a8ff0eb8340a371dfceec8dec84cca33"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.11.0/ids-v0.11.0-linux-amd64.tar.gz"
      sha256 "ecd7e6d2aa16a2fc6d2c52b2ae9cbb95a8ade394f948ea468bf5e39ac6d697a9"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
