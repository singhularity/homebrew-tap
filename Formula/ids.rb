class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.15"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.15/ids-v0.5.15-darwin-arm64.tar.gz"
      sha256 "86f5db943c7d20b2ff1d67660d3c0ee496c1833caa7e84f95a4093672e3263b2"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.15/ids-v0.5.15-darwin-x64.tar.gz"
      sha256 "6edb3724a5c3f7aaffbf3ff4129773f13a9893b26829eb328532ad6c5f5e5f29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.15/ids-v0.5.15-linux-arm64.tar.gz"
      sha256 "f502c1e8142d8918bff234c10ce99e3430775244495fcc4367cb5670a17d9074"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.15/ids-v0.5.15-linux-amd64.tar.gz"
      sha256 "4179943f00d5fd5587c8d321537f5cae411f10e8492852e71f0abdd74b8557f1"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
