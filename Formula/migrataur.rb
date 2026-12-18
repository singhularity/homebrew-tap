class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.indieprise.com"
  version "0.12.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.12.0/migrataur-v0.12.0-darwin-arm64.tar.gz"
      sha256 "e75738fc16f378c644d6db57ab5abcf1b466d54e9a3650eb3afb87d2fad9b578"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.12.0/migrataur-v0.12.0-darwin-x64.tar.gz"
      sha256 "64db33f45287e902fc1699e3daec015e604c900624e0f141f0bb06ccd86a9715"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.12.0/migrataur-v0.12.0-linux-arm64.tar.gz"
      sha256 "13c844d28c50841187e841f0782bd178b305726d66a892d2a2454f190441683b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.12.0/migrataur-v0.12.0-linux-amd64.tar.gz"
      sha256 "a514700ff8742fcd474eabd2b61bffeec68fd95faa6a12ace110eda023483d9d"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
