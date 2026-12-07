class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.21"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.21/migrataur-v0.8.21-darwin-arm64.tar.gz"
      sha256 "58c0eecb2e5f0cdba4d86c558f64cb97d9166b37b403af5c6a4f8627d862ec79"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.21/migrataur-v0.8.21-darwin-x64.tar.gz"
      sha256 "d7c15e29b13a089a2513958c33860d804a2e1256c586fe34bbde5f4c4e8bac35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.21/migrataur-v0.8.21-linux-arm64.tar.gz"
      sha256 "8e5dffa703661e5e7f4674a54e868ad62dbd2165682458b39855679a7966ff14"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.21/migrataur-v0.8.21-linux-amd64.tar.gz"
      sha256 "b8ff0f567996c57f4faef7196e026c8ecb64d12d25f7a9d9e7149354eaeeb02d"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
