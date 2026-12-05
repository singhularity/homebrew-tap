class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.14"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.14/ids-v0.5.14-darwin-arm64.tar.gz"
      sha256 "4e65279b444d8b538799461807d0647fd2dd8bc0299a9c6c4700e6091fc68787"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.14/ids-v0.5.14-darwin-x64.tar.gz"
      sha256 "7a03cc9d7eb3087c8c449d13d3fcb642827661d66b2f4c9d90588df3b1d61e36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.14/ids-v0.5.14-linux-arm64.tar.gz"
      sha256 "9712d87377044426cb46f0ee423ab59abcf2e27e7b412cfe0001390edca3bde8"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.14/ids-v0.5.14-linux-amd64.tar.gz"
      sha256 "f270d52a4e2c14759b3701c3a666f74176e02a244a81734bd36ef2555adf447f"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
