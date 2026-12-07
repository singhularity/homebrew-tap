class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.18"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.18/migrataur-v0.8.18-darwin-arm64.tar.gz"
      sha256 "154199dac26334c01ba447a76f80638236abb86fb52bf8a771e518be376b7563"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.18/migrataur-v0.8.18-darwin-x64.tar.gz"
      sha256 "0fb2e2f8a3e0cc06828416ecce43d442cdacd5e1e88b5e5386662a5d44aeffba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.18/migrataur-v0.8.18-linux-arm64.tar.gz"
      sha256 "d4d19e4275c0eec63575a05f344921af27f4b617d35b7f7d3907b681d255c7a9"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.18/migrataur-v0.8.18-linux-amd64.tar.gz"
      sha256 "299daf27ee13bdeaa4a1128e0a0827f127d62828e4de373a4bd734718443d421"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
