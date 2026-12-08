class Codescribe < Formula
  desc "Always-on repo watcher, commit journal, and automated code reviewer"
  homepage "https://indieprise.com"
  version "0.1.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.1.0/codescribe-v0.1.0-darwin-arm64.tar.gz"
      sha256 "6fca4e59cb2090731efbd915ec1e03534efd9ffd05213219e0d8bcba9f28b13a"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.1.0/codescribe-v0.1.0-darwin-x64.tar.gz"
      sha256 "b509b021e8ade4a5bf09b32c5efcf725ebf84199f8f53dd0123f3738b95e8c4c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.1.0/codescribe-v0.1.0-linux-arm64.tar.gz"
      sha256 "a10273e4e1032b752efcf597ebe1358f93c770957dd88e8d8b3ecca3b8c93694"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.1.0/codescribe-v0.1.0-linux-amd64.tar.gz"
      sha256 "d85e01587f2f4e5e62981ba15a03dda879c0fe8ef90583ff0740a1d84d888e35"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
