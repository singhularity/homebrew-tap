class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.23"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.23/ids-v0.5.23-darwin-arm64.tar.gz"
      sha256 "9249e5d40c9e7ae701af39c534be1daa476a52df397e7231ef68b0542658d65b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.23/ids-v0.5.23-darwin-x64.tar.gz"
      sha256 "b85e3db52dec977270e8b785ee0b57286536e45555dec724170dce56b3d1d193"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.23/ids-v0.5.23-linux-arm64.tar.gz"
      sha256 "cc5b0f41a19bda81546cf0dd3794ddb0cfba3bd79c68a4eda060dbc24c70c9ba"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.23/ids-v0.5.23-linux-amd64.tar.gz"
      sha256 "5f40db797d62b18db32cb733b0acd922b9e02411253bfa90079e5223a5343fdf"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
