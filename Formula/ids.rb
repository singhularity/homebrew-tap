class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.27"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.27/ids-v0.5.27-darwin-arm64.tar.gz"
      sha256 "342f59956ac234d7323719ae5cc04243eefa8e90b47dcce9f8b445b160b6c315"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.27/ids-v0.5.27-darwin-x64.tar.gz"
      sha256 "63d023bdad6743793f164589daf1253ff882f46b97109b577522d20bc8c174d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.27/ids-v0.5.27-linux-arm64.tar.gz"
      sha256 "183d4c339b4e80dacd1e393d695a77ecf0fbc57d5bc28358015149bc6d0dd767"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.27/ids-v0.5.27-linux-amd64.tar.gz"
      sha256 "193260f09bc64f45a1722844c18213515e45ab9f81e0158e90c10903f9b4cc2d"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
