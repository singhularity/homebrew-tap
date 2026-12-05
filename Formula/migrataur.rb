class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.11"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.11/migrataur-v0.8.11-darwin-arm64.tar.gz"
      sha256 "23e69481ada52310cbc95b6f36642edd8c3f7379720a61a6fe18eae381d769b1"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.11/migrataur-v0.8.11-darwin-x64.tar.gz"
      sha256 "309e925c5631ee4f7c3e631bd152ce1bc4c1dc07f74ec525b25500d8de0b83c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.11/migrataur-v0.8.11-linux-arm64.tar.gz"
      sha256 "9cdda82da57248c724878ccbe2452796eddf2f29b2d0d93c2f1dd16b23d62f78"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.11/migrataur-v0.8.11-linux-amd64.tar.gz"
      sha256 "b8030da52277f5d71deb998ef33d01b5e9c242ff9fe1bc8a728af5b9c889cc41"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
