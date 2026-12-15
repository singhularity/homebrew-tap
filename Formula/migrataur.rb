class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.indieprise.com"
  version "0.10.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.1/migrataur-v0.10.1-darwin-arm64.tar.gz"
      sha256 "289d679ebe0b2b2dbb898dcc97ff87c3c582f1969231e3a233976c91abb08823"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.1/migrataur-v0.10.1-darwin-x64.tar.gz"
      sha256 "212db6574b9370057c3d5dd7f0153e2c370465f3d710433d830f59e776bbfdb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.1/migrataur-v0.10.1-linux-arm64.tar.gz"
      sha256 "39e75cebd53ab1194f40f8a2783a7c19148be6f2c73d38ef4159537d0f095444"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.10.1/migrataur-v0.10.1-linux-amd64.tar.gz"
      sha256 "1b8dedab79cf601a3de92fe2b3727c3c862e89046c624b50788e230463838877"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
