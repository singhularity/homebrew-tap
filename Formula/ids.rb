class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.7.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.1/ids-v0.7.1-darwin-arm64.tar.gz"
      sha256 "f2266a7ba6ddaf5ab527862b3392a2c48c532e2b443d113b8bc4cdb3d1ed67a3"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.1/ids-v0.7.1-darwin-x64.tar.gz"
      sha256 "a1052465408d160327fa3558b5a4986e64497c0ff9b482d4202afa1e208b7e76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.1/ids-v0.7.1-linux-arm64.tar.gz"
      sha256 "cd01e037d8ffe9cc570c0811f3e9e83484752f272a412967a4ce246481a538ad"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.7.1/ids-v0.7.1-linux-amd64.tar.gz"
      sha256 "f3fb3625a88b4107753b3f536b64ae9b6d1bddf3de03e66fe6154b73e01eb2f1"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
