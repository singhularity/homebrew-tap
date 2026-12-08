class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.6.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.0/ids-v0.6.0-darwin-arm64.tar.gz"
      sha256 "033210acd70b2149b80a5abee24099aa3edb560752c3397715933eb990e9d8a3"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.0/ids-v0.6.0-darwin-x64.tar.gz"
      sha256 "e3b1f1b31537d81c97b0cd5b8e6454f20702bfabd23b4773e182b9a6faec120f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.0/ids-v0.6.0-linux-arm64.tar.gz"
      sha256 "6068bc920a7370190438603e31868f3fe11db08368a7120c6a3c3acdc1dd5718"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.0/ids-v0.6.0-linux-amd64.tar.gz"
      sha256 "387095dc072e522740853bdd6264e5672ff73b33c94960e054749abab0d18841"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
