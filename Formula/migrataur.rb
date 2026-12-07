class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.19"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.19/migrataur-v0.8.19-darwin-arm64.tar.gz"
      sha256 "d62d78555b7b15bdbcc0024d591fc25bbe308b5fa03bb83f26228ddf31d02f14"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.19/migrataur-v0.8.19-darwin-x64.tar.gz"
      sha256 "eabc72019e47b937fc18325b449821ae9036a305d6f75f5011e1a5538bfd4469"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.19/migrataur-v0.8.19-linux-arm64.tar.gz"
      sha256 "5cd5794f64aa0a03db567bf3abc56230c357147bbde51edaaac9f5797c996088"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.19/migrataur-v0.8.19-linux-amd64.tar.gz"
      sha256 "c295b830392b5fe74582e6626a6969a35b6a19c98d03061888c99c208a992d0a"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
