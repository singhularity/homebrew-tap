class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.12"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-darwin-arm64.tar.gz"
      sha256 "7d87b4017b9d6462f71b411224fccc0e80bb99f1cad53723b34c1036c9de7fbf"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-darwin-x64.tar.gz"
      sha256 "8d82d3752cb01dec3c12f406f634532892bf0f488a23e2824a788c5af13d18b4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-linux-arm64.tar.gz"
      sha256 "3dbb642ec333fe32b467124ff18697708117b9cf6e0a859c410994181263d225"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.12/devsbill-v0.5.12-linux-amd64.tar.gz"
      sha256 "54a78e6ef31c8fd5afafacec94ed20f0eaee991030c4fd9327390efc3f7e8cf2"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
