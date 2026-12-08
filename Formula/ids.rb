class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.6.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.1/ids-v0.6.1-darwin-arm64.tar.gz"
      sha256 "0a44b49c4d11cebe6c5573c414cc306c027f84d8cfcc2a139c3e416cabb3984f"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.1/ids-v0.6.1-darwin-x64.tar.gz"
      sha256 "f0cd07f0f83fe705af6699c71357d59d98507439632d38258ff13be1461bb942"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.1/ids-v0.6.1-linux-arm64.tar.gz"
      sha256 "fda59c375d83f70c8118c6f8ac0ce9afca101d0419c8f79a94bdab4071b9f28d"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.6.1/ids-v0.6.1-linux-amd64.tar.gz"
      sha256 "8945a918a2726554b4af8dafce7e7275e06cb6809bdb5cd014e3000b6b150b64"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
