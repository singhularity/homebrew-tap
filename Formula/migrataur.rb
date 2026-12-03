class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.10"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.10/migrataur-v0.8.10-darwin-arm64.tar.gz"
      sha256 "2538b028a7547589198be41a9ee9e9a33e53b241afdc64189a450a7c4adfea93"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.10/migrataur-v0.8.10-darwin-x64.tar.gz"
      sha256 "d5e38859fe1c3777ef68d4266d1bba848602ec5f9fe6186cc358c2697775b1bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.10/migrataur-v0.8.10-linux-arm64.tar.gz"
      sha256 "7212fbc37edfb02133b0348f5ae0b97c464db83226307c318163e07b7d73ec2e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.10/migrataur-v0.8.10-linux-amd64.tar.gz"
      sha256 "c55d04c6963760bd0c6bdb037a5d748a65058401fe4a8afefaa61d0342d24096"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
