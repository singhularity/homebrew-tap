class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.indieprise.com"
  version "0.6.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.0/devsbill-v0.6.0-darwin-arm64.tar.gz"
      sha256 "3718ba0c7398d0d9b5ec20017b4f0767ce1f4758f09712f7e5bce6e8b5fc90b3"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.0/devsbill-v0.6.0-darwin-x64.tar.gz"
      sha256 "b05389dbc0c4e9ba343bbd8e2d72b97b19a67e466fbb7a066f6fdc78a41907e0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.0/devsbill-v0.6.0-linux-amd64.tar.gz"
      sha256 "1edf5ade0d23716d82ef970e1cc4f45441668d02ef3d6694450cff20d3f61914"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
