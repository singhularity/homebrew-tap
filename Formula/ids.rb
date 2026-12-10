class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.14.1"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.14.1/ids-v0.14.1-darwin-arm64.tar.gz"
      sha256 "c99d42a47d06331282346e5f4be0275ec60d35440b47055b9e71c2868da6eee7"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.14.1/ids-v0.14.1-darwin-x64.tar.gz"
      sha256 "bc21251b5925519ecb4c495d5fc2e19172e6e952ade95fa14b2df8e3a415b73f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.14.1/ids-v0.14.1-linux-amd64.tar.gz"
      sha256 "879a604996a962c41655c8d41394317691c98d349b3c8450ef420bf66dddc4d1"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
