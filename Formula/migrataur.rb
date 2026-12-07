class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.20"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.20/migrataur-v0.8.20-darwin-arm64.tar.gz"
      sha256 "f77406f27d9772bcad371a1be0b58fd15f93732ea22b8273efed600da9ad4535"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.20/migrataur-v0.8.20-darwin-x64.tar.gz"
      sha256 "8d68bc07e3daba92473d80935176c119f5e7c978ec51c4e1b6e1a0ffb1fd7855"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.20/migrataur-v0.8.20-linux-arm64.tar.gz"
      sha256 "b37598330c6d0d0a714357cae135138c2beb0c666d1fd7f55b5cdbdf026ba8ab"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.20/migrataur-v0.8.20-linux-amd64.tar.gz"
      sha256 "db8d259664faf827ca77351333a0e20322f131f3be331e0b5e14c484e86295c2"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
