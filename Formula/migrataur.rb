class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.12"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.12/migrataur-v0.8.12-darwin-arm64.tar.gz"
      sha256 "89ace7fcaa66ff2ec4927f03d386431c54c8c932f5663b673df0039d8ac46094"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.12/migrataur-v0.8.12-darwin-x64.tar.gz"
      sha256 "f874695f30c745d59181be7e28140de78da8acc1e38f36de27dd764c7a080d13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.12/migrataur-v0.8.12-linux-arm64.tar.gz"
      sha256 "2ee24de6c27e1938f596c4a037eb109b4f2c97a59df830eab437906ed34505ec"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.12/migrataur-v0.8.12-linux-amd64.tar.gz"
      sha256 "814468571af74aff54c0059d8b494ccad209a70f8efe28418a565151ae675969"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
