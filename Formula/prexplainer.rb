class Prexplainer < Formula
  desc "Code explainer and tour generator"
  homepage "https://prexplainer.com"
  version "0.11.10"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.10/prexplainer-v0.11.10-darwin-arm64.tar.gz"
      sha256 "1efa2eaf0fc631e981fe3aede036242b74e1ba74f5e60201a8aa1c08db2c13dd"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.10/prexplainer-v0.11.10-darwin-x64.tar.gz"
      sha256 "0352afc4b3899dec8c5f5d89fb0a7635ef2a281b8d80037ab8ec3aa6c8acd2a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.10/prexplainer-v0.11.10-linux-arm64.tar.gz"
      sha256 "923cb445a72fceda176914552ea638c3d1c6fe30c764c8b80f6df6a650252557"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.10/prexplainer-v0.11.10-linux-amd64.tar.gz"
      sha256 "fad71137a38a77df77afd39be6bfd1da59f626a9b06ef57bdca7395f83e68a6b"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
