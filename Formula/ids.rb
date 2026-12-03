class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.13"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.13/ids-v0.5.13-darwin-arm64.tar.gz"
      sha256 "bdc477ccf3483a0a6b4fd577969133df0230b97b514ab86cb7bfd2eb27804dea"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.13/ids-v0.5.13-darwin-x64.tar.gz"
      sha256 "21c70b7d9f26f28a3c7dd5501aad6a15373dcb252d36e57ecde3e88bba78c3a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.13/ids-v0.5.13-linux-arm64.tar.gz"
      sha256 "306065e3549d91220aa4151bea80f5c0533ffc416ea79e2cce9982c55dbb2892"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.13/ids-v0.5.13-linux-amd64.tar.gz"
      sha256 "8bb5964f3f7e911120887070b2733b2ac50d70d7bfc7f57a52176eff027ad382"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
