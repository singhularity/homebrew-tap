class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.22"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.22/migrataur-v0.8.22-darwin-arm64.tar.gz"
      sha256 "295205fea65594b52d44730c002bae8e267c6605c4a9160e40722b7978fc8548"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.22/migrataur-v0.8.22-darwin-x64.tar.gz"
      sha256 "3fb74804b97423ef660914a273f92f10ea8b389693402a30e168b23541fe0348"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.22/migrataur-v0.8.22-linux-arm64.tar.gz"
      sha256 "792e1c3d99886d3fa620b631b4e37331efd50e60c08f10a428ce6c8d63dcb53b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.22/migrataur-v0.8.22-linux-amd64.tar.gz"
      sha256 "0a8951930c23e1bd9a20517ec63bad72066790af392118ea1ef7bd666841d042"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
