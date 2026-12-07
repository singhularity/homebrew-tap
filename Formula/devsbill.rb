class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.11"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.11/devsbill-v0.5.11-darwin-arm64.tar.gz"
      sha256 "861e3ea20c571b07959126ac8658e8e759278dde27d65c5a261df8fbed5b3b37"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.11/devsbill-v0.5.11-darwin-x64.tar.gz"
      sha256 "73248883dcae6d169a0da6771bc769a8d4c4153f8f18b99ebe36576bdb4cc0f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.11/devsbill-v0.5.11-linux-arm64.tar.gz"
      sha256 "919fa5b6b0c39f064178de748ff3097aac76264802adf5e04c7eff9dd4750d0d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.11/devsbill-v0.5.11-linux-amd64.tar.gz"
      sha256 "2df45fb5b25c3365010bfbbccac684cd2d5e3565910c49b4577088a531ec2b49"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
