class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.9"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.9/devsbill-v0.5.9-darwin-arm64.tar.gz"
      sha256 "6e62954d9e299c21aaffa9aea9a756b030c255ed50a8623774202e9ae1a4b883"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.9/devsbill-v0.5.9-darwin-x64.tar.gz"
      sha256 "712456c89731a15372b22071b7eb96170318aa3661c2861ee07e147063453f12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.9/devsbill-v0.5.9-linux-arm64.tar.gz"
      sha256 "88ca4c46b2bfd97e8a0d5764a0adc582e32dd6f44d5ec73b03bbe6648bceff03"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.9/devsbill-v0.5.9-linux-amd64.tar.gz"
      sha256 "7f667ddd17f7eb764c0cda298953fcd4e867e469e842945993bcfb5b92eacea7"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
