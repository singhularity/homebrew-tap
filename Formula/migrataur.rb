class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.14"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.14/migrataur-v0.8.14-darwin-arm64.tar.gz"
      sha256 "23b8a8d0782df5e955a64280c523876c55eb7c6437ca94a73a3e2e17ea0b31a9"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.14/migrataur-v0.8.14-darwin-x64.tar.gz"
      sha256 "484521b1ede3a950770c3916cdc634d3f1dcff69f6ae75ab2548ba4122e9ecfa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.14/migrataur-v0.8.14-linux-arm64.tar.gz"
      sha256 "53e5ca48c288e716dff3a2d62fa17f941b39efc313b6580e134720e4c3127ae5"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.14/migrataur-v0.8.14-linux-amd64.tar.gz"
      sha256 "84211526c6e4e7845e317bd0334a36c70b9d3622a68f8e03dfc9d92b332224de"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
