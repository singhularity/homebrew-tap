class Codescribe < Formula
  desc "Always-on repo watcher, commit journal, and automated code reviewer"
  homepage "https://indieprise.com"
  version "0.3.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.0/codescribe-v0.3.0-darwin-arm64.tar.gz"
      sha256 "0e76438b78877c4a2ea4b41d3941378bccb4a3c01ac30e37c40977d17844fbdf"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.0/codescribe-v0.3.0-darwin-x64.tar.gz"
      sha256 "18c7aee5b3a402a28145bf6a38693366b4f4931bdaf01f5c802edc66a7592ea4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.0/codescribe-v0.3.0-linux-arm64.tar.gz"
      sha256 "cda14390b22d66d2d927c4ab728fc59525569a35874238942ada3c1754080f41"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.0/codescribe-v0.3.0-linux-amd64.tar.gz"
      sha256 "73d88e000e1ed2be01e0fa740467e7742ee34a7650f2d4ec1cad5c7d3aedc1e0"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
