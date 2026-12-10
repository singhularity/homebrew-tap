class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.13.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.13.0/ids-v0.13.0-darwin-arm64.tar.gz"
      sha256 "66568b897b69c42be0ed200e27c6b7e30d94a942a7ca3ce050d020f3f892fd30"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.13.0/ids-v0.13.0-darwin-x64.tar.gz"
      sha256 "635e9be176a4c69b1347caf43d9b05defe21679ac5c06ff346d528ca844cd4d4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.13.0/ids-v0.13.0-linux-amd64.tar.gz"
      sha256 "617fc124c5e7284cd8e39b2e91fb65f145dcda9b2b760c066ab9421cd2e0bf70"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
