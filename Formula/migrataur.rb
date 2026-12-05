class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.13"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.13/migrataur-v0.8.13-darwin-arm64.tar.gz"
      sha256 "91b3a1a608c5d9776adbd77926225f8231237d4a9bfe435a78e710ca5ee8ae66"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.13/migrataur-v0.8.13-darwin-x64.tar.gz"
      sha256 "9e45ec70e9f7d9ce0b5eda55719d9dfe82a1b3774d89ab2b3a32044ec10bfb97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.13/migrataur-v0.8.13-linux-arm64.tar.gz"
      sha256 "f8557ea5d5ec0cf752b8430d0d8e20cd112f1e9528c434f254631d5cae91ae5e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.13/migrataur-v0.8.13-linux-amd64.tar.gz"
      sha256 "880a8d59c197f4aeab2431b24c206b0014313daf949cf40549628470abf07a60"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
