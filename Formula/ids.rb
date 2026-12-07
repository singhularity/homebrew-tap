class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.22"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.22/ids-v0.5.22-darwin-arm64.tar.gz"
      sha256 "b195915b1d0cf23c474cee67c7cf8662082f7a7122ae1c38e33ef7365171532e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.22/ids-v0.5.22-darwin-x64.tar.gz"
      sha256 "8c62e9573e108f428e075556a395e6ee42d556f6baf124334f6f61c7799cb91b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.22/ids-v0.5.22-linux-arm64.tar.gz"
      sha256 "b385ef6906594c87a85b1029bb63c543ec88b8ff0fe4a92cec69bdf6a9da4858"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.22/ids-v0.5.22-linux-amd64.tar.gz"
      sha256 "02428ca105bc03acf25d5cc1a2a5a7ac7eb3a87f3dcb2793cf02227c9e21c901"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
