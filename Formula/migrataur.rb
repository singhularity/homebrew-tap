class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.indieprise.com"
  version "0.11.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.11.0/migrataur-v0.11.0-darwin-arm64.tar.gz"
      sha256 "1bb4a264087bfc3c85efcfd87de7ed6f49a768668a555cd96a8b076edc6c39ae"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.11.0/migrataur-v0.11.0-darwin-x64.tar.gz"
      sha256 "2da1013fa9179c1756cf44131842d44a85fce9ef9c0236eb8eb7eb527fc8dc16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.11.0/migrataur-v0.11.0-linux-arm64.tar.gz"
      sha256 "42daab642f46211389c7d0b12b75776ebe9f3a120ee13e7fe8aeecc1b7cbb399"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.11.0/migrataur-v0.11.0-linux-amd64.tar.gz"
      sha256 "01d2d5c73bdfa536c027770512f0d463976d7d88b1074b8e190770a5842ad719"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
