class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.29"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.29/ids-v0.5.29-darwin-arm64.tar.gz"
      sha256 "6a7acd2bea1877c2baedd7559559e0db721019c09b3e745aa21311243e999c91"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.29/ids-v0.5.29-darwin-x64.tar.gz"
      sha256 "d9e89f63c8143342fb680463c8c0bc66da08fc053ccb9fb65e48e46df9d76c56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.29/ids-v0.5.29-linux-arm64.tar.gz"
      sha256 "61e08d4d64222a709edcc0e472fbce2b571f16b82ef83646f633b147069cd53c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.29/ids-v0.5.29-linux-amd64.tar.gz"
      sha256 "0f5fa1da7816c9b4b26b74bd2e612c2bc8cd7e057959ffa40dac3908ee9ff4f2"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
