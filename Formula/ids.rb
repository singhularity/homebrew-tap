class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.5.28"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.28/ids-v0.5.28-darwin-arm64.tar.gz"
      sha256 "d70c2cf75699c0531421f4797f840d94e2d1a460466f4b0e00bf1ff57678c931"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.28/ids-v0.5.28-darwin-x64.tar.gz"
      sha256 "32c17ef7607f9d141b6419d0b04a82de27a320475f13ddec50184288b0432d56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.28/ids-v0.5.28-linux-arm64.tar.gz"
      sha256 "8fa4b29117600393c61e366e34d6c3d879e8685fd8323e8880fbc40e79ea91ff"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.5.28/ids-v0.5.28-linux-amd64.tar.gz"
      sha256 "9134df055da66f68cb208b0cbe3b08e21f9161d73914109a381e341e8016a8d7"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
