class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.13"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.13/devsbill-v0.5.13-darwin-arm64.tar.gz"
      sha256 "a9c8c743c5648869d39a73b84c6361716a0deaf274d69a008c2e8fa32c9f82fe"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.13/devsbill-v0.5.13-darwin-x64.tar.gz"
      sha256 "1c751955b6af1d9b4c23bcd95792e55d3b3034921a38c8feea8d893f8cffc045"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.13/devsbill-v0.5.13-linux-arm64.tar.gz"
      sha256 "45cb8eb965d20dcb9d33c5969f68b82a7ba07d3c09f26c8cc4ee5c289dc96226"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.13/devsbill-v0.5.13-linux-amd64.tar.gz"
      sha256 "63739ab86338baf8bee0416926be3d19006b73e860e0aa94ae36e097380a8bff"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
