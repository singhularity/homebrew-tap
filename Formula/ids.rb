class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.18"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.18/ids-v0.5.18-darwin-arm64.tar.gz"
      sha256 "8676bf96aefdae3e7999066c41fd01683b8b368f1efc808dfe9f41f7c6215905"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.18/ids-v0.5.18-darwin-x64.tar.gz"
      sha256 "e988c1679a4e51adaaa7a37f11fc9a3d31408891a2d91b93e4c63c552ceebba5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.18/ids-v0.5.18-linux-arm64.tar.gz"
      sha256 "7769333d0fa89c60849f34e5e9a5c9893df01cd3886fa377a8519ce5810e8eff"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.18/ids-v0.5.18-linux-amd64.tar.gz"
      sha256 "7049ca8d8bfebe0ed2263a9403ecc62f21193587060d3e02ce133de585f53dff"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
