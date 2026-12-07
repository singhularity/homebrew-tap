class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.21"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.21/ids-v0.5.21-darwin-arm64.tar.gz"
      sha256 "bf499d5e009b998d22845e6248c8d04f7f25c4e5a82139bd5c6b744e21fd3a65"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.21/ids-v0.5.21-darwin-x64.tar.gz"
      sha256 "03ea8aa8275212eba2fff9727be32d73ba12c8e637a4d458c176d9af31d98985"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.21/ids-v0.5.21-linux-arm64.tar.gz"
      sha256 "ede8c882e849bfb8faca15db0de6e3f79ef40e6da1516c05238fff5df4368d1b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.21/ids-v0.5.21-linux-amd64.tar.gz"
      sha256 "71cdd2856bc1ae1bd33da701bde2a7eb6b2aa8b99131812f414ac14f0f603d58"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
