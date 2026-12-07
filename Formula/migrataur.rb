class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.17"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.17/migrataur-v0.8.17-darwin-arm64.tar.gz"
      sha256 "5b46192f843b1097483694746e8fd9b1769716a6487eb6102f98772371720f20"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.17/migrataur-v0.8.17-darwin-x64.tar.gz"
      sha256 "18f82b0dcfb7b0c9f982e2764785a3ab34fe62b093b319d68c4b17b8f9afbec3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.17/migrataur-v0.8.17-linux-arm64.tar.gz"
      sha256 "236c659843f6f48798c349e23e6c3d037beb6a077d8727788ca34ca29ff2e6f3"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.17/migrataur-v0.8.17-linux-amd64.tar.gz"
      sha256 "404b8d42de836cfdcef6555e2bc0aeca0d4bcb45bcb570ad23e3f0548af50bad"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
