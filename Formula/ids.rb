class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.17"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.17/ids-v0.5.17-darwin-arm64.tar.gz"
      sha256 "7a4f5437fa0f7ba3f77638f34eb18358bac45f97896f863b2aa97312691346fe"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.17/ids-v0.5.17-darwin-x64.tar.gz"
      sha256 "4046eadabfd45a1de0bed323dbe2483be88ca8671a41581a42308b209dcfe3c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.17/ids-v0.5.17-linux-arm64.tar.gz"
      sha256 "e31792afa4170aaeac7ba8e94ddc8847e271187f3b15c4031aa9acf2ca580c72"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.17/ids-v0.5.17-linux-amd64.tar.gz"
      sha256 "c200fe31e8f612f331b10526fa2d56b36f0c433731a027b48735e35987eca59f"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
