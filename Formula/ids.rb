class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.30"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.30/ids-v0.5.30-darwin-arm64.tar.gz"
      sha256 "94f36cfcf8a236cf2893ef9f762a9e965c5321ffcf9bf8784b28be83213ad534"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.30/ids-v0.5.30-darwin-x64.tar.gz"
      sha256 "e8c6d972cec2a64cf79944286213ec6a40b4d294dc1383bcb785bb5c7ee93298"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.30/ids-v0.5.30-linux-arm64.tar.gz"
      sha256 "840805b319212f56e7f9bfac395bbdaf9234390f4a664f1484c73da69250aca7"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.30/ids-v0.5.30-linux-amd64.tar.gz"
      sha256 "c8e838efab759653ba11dd3437a49896615f5daba8b69c0c569b48053694eba2"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
