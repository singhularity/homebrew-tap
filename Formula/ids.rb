class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.12.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.12.0/ids-v0.12.0-darwin-arm64.tar.gz"
      sha256 "4983250197d803c372c318400cd03aff30d41777cf2850b0c85afb1d43830bdd"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.12.0/ids-v0.12.0-darwin-x64.tar.gz"
      sha256 "a8e6de6d721f5ceaff2bd8f0e1e51924b76973f9ede193cd5b2c11683cfc3e4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.12.0/ids-v0.12.0-linux-arm64.tar.gz"
      sha256 "d33b33cf61fac144314453bdd1eb4d9eea43795c86a5cd40ca5a5aea59666cca"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.12.0/ids-v0.12.0-linux-amd64.tar.gz"
      sha256 "8870ac92fa787f841dcb3b5cb70a503633ba5db6b67dc69609c60ee5378fa00f"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
