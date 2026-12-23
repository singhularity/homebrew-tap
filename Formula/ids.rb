class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.17.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.0/ids-v0.17.0-darwin-arm64.tar.gz"
      sha256 "9e9d3783c5937b13fc398323cab0ca989452f2bfd1214b72e3fd8091981edc6c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.0/ids-v0.17.0-darwin-x64.tar.gz"
      sha256 "ef5fbcfb181d8ddaa50f99c9d502ede4e9bb9f21a943b7878c5046644bc2c1c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.0/ids-v0.17.0-linux-arm64.tar.gz"
      sha256 "03eaeb17f4afa6f7163dbf26852080db1935801a9050890b5f4113290685598e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.17.0/ids-v0.17.0-linux-amd64.tar.gz"
      sha256 "7a287a84063ad17e51db8a28789a861ffbd26f73a7af61290be6d75704e92bb0"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
