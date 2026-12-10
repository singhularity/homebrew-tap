class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.indieprise.com"
  version "0.9.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.9.0/migrataur-v0.9.0-darwin-arm64.tar.gz"
      sha256 "0666cd761b7aaf5fa2da0c0ca26b960aed5c56bcb7d023c0c459215100332206"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.9.0/migrataur-v0.9.0-darwin-x64.tar.gz"
      sha256 "a8e4b6064157b031b448f54432e84b76e7a31f034c6c90a40654e57811b20796"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.9.0/migrataur-v0.9.0-linux-amd64.tar.gz"
      sha256 "106b5ec0b0165c40d15fdc15eccea9ba35bc1ef49cc948156cc390acf75135e6"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
