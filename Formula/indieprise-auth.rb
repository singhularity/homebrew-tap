class IndiepriseAuth < Formula
  desc "Shared credential and keychain CLI for Indieprise tools"
  homepage "https://indieprise.com"
  version "0.6.2"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.2/indieprise-auth-v0.6.2-darwin-arm64.tar.gz"
      sha256 "f372ff759afee0dc324fbdd37496645cb84cd80ff5e1b575f1cc270a2f544517"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.2/indieprise-auth-v0.6.2-darwin-x64.tar.gz"
      sha256 "abf8ae3b07440f16c1e904c7ae9ab32bae69909caeebad48d75a8c20ae6ad6f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.2/indieprise-auth-v0.6.2-linux-arm64.tar.gz"
      sha256 "3157260257771e4f3ec694956993445d2ab2d328b77cd0ab2a1be975935ece14"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/indieprise-auth/v0.6.2/indieprise-auth-v0.6.2-linux-amd64.tar.gz"
      sha256 "bba0769de950b907a8b83e180958fce1b8b800afb5696dfa9a600c1582a619ad"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
