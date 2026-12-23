class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.indieprise.com"
  version "0.13.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.13.0/migrataur-v0.13.0-darwin-arm64.tar.gz"
      sha256 "fc1adaba0296b54ce7d372d049cc0f1f4ea8e20f3aec847ddbfa0297beb14e04"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.13.0/migrataur-v0.13.0-darwin-x64.tar.gz"
      sha256 "ee92c95337579028c5f16cd4d515502f001780bb5d7e25702c2fcf865b88b547"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.13.0/migrataur-v0.13.0-linux-arm64.tar.gz"
      sha256 "2900e4cfffbe8970b802dbf3f8d1177b860343d1ab0066d25150dc76b6e3bf01"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.13.0/migrataur-v0.13.0-linux-amd64.tar.gz"
      sha256 "8f2dbfd23718799721bcb7d34dbc320316bfebdc44a0b7aa83b047a621a15340"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
