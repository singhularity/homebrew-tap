class Codescribe < Formula
  desc "Always-on repo watcher, commit journal, and automated code reviewer"
  homepage "https://indieprise.com"
  version "0.3.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.1/codescribe-v0.3.1-darwin-arm64.tar.gz"
      sha256 "59e33a39d6aa5f7c1a1672f57800d4ee6e9c1bf3e9fe3cac091e063f83c9ae9b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.1/codescribe-v0.3.1-darwin-x64.tar.gz"
      sha256 "9fd0b86c6f9a8afd2155c318ed25c212695866138f4014cf6993470dffe4032b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.1/codescribe-v0.3.1-linux-arm64.tar.gz"
      sha256 "7c4126cf4a6ed2fd2d6c626100411b0f571003404f7700003317edf415a04085"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/codescribe/v0.3.1/codescribe-v0.3.1-linux-amd64.tar.gz"
      sha256 "d14baeae7997d7867c39ee52515963d468df2e81798a0d32c810d33ba0dd45d2"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
