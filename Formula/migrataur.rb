class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.23"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.23/migrataur-v0.8.23-darwin-arm64.tar.gz"
      sha256 "4ba0ff2fadd8f719c8027d52bccf039f81347db24f33131174783fe380cdcf2e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.23/migrataur-v0.8.23-darwin-x64.tar.gz"
      sha256 "c359a764d6944d6c6a6daabb87cacf0a2c308625236b65e639517fe40225841c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.23/migrataur-v0.8.23-linux-arm64.tar.gz"
      sha256 "cfa9a71e26ee6fd93b4b11ee7200866540b9f78bb63b26a3fc7d751be43c2260"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.23/migrataur-v0.8.23-linux-amd64.tar.gz"
      sha256 "98e6a459f6a66057eee4d8b1d2a66fcd72e1f2ce5f4974fa5015e010cf1bae2f"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
