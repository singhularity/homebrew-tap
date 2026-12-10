class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.14.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.14.0/ids-v0.14.0-darwin-arm64.tar.gz"
      sha256 "3500de3456d39761433a41d6062fea0fb7735ed8b49afcb51edb74c42ea1156e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.14.0/ids-v0.14.0-darwin-x64.tar.gz"
      sha256 "c3a963ae7c43749c1687924fc8c1c93e47886b5d6d9e5f5da62eebb5e68b24fa"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.14.0/ids-v0.14.0-linux-amd64.tar.gz"
      sha256 "8c32e401998b85c51fcb49fe3de9413036eb74523aa1bdaf40e42c4084709280"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
