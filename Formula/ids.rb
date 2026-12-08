class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.7.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.0/ids-v0.7.0-darwin-arm64.tar.gz"
      sha256 "28b431ca9e5fce3cb60b9b929275fea927972ecbd02b88b3b12be1ddab32b003"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.0/ids-v0.7.0-darwin-x64.tar.gz"
      sha256 "aba2c7813f5a2d22515222c392f45f86f8bb6eb7cc74fdd32f696402482a84ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.0/ids-v0.7.0-linux-arm64.tar.gz"
      sha256 "802486a5adaab615180b9e7ce5672f7ed0108fdc4b3e22b13a1a5533326dbc39"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.0/ids-v0.7.0-linux-amd64.tar.gz"
      sha256 "7773b57d857b2fa257971c9273cb3d260ab2db642ae73a8031b94010a3c354af"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
