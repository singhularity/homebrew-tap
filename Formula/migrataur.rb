class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.indieprise.com"
  version "0.10.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.0/migrataur-v0.10.0-darwin-arm64.tar.gz"
      sha256 "51b4bc457627f054bb8fa7b74d89cf1430bec6161843e79cf92ccb5bd9682dcd"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.0/migrataur-v0.10.0-darwin-x64.tar.gz"
      sha256 "87118b1973e3e1c160ab8a4090c9c6f2d3ef1a15fc5e6b62c27afa530299a2b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.0/migrataur-v0.10.0-linux-arm64.tar.gz"
      sha256 "c09c3fb368aba0af5e83fd032878775fd0751ccfa2b015567ac27e7853f0f239"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.0/migrataur-v0.10.0-linux-amd64.tar.gz"
      sha256 "79b1f3b90875f091987ff9b9097a032353140222a73e8cc0fbb56366bd398d91"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
