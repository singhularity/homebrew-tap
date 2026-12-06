class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.16"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.16/migrataur-v0.8.16-darwin-arm64.tar.gz"
      sha256 "0685f3e5ef7d1deb298ae762ad826bdbdf15ec5f18e779da84886433f0705631"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.16/migrataur-v0.8.16-darwin-x64.tar.gz"
      sha256 "9e25152400e02e1c899e5e984d8a9a32da9e5040041d0b8ac509b821663c915f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.16/migrataur-v0.8.16-linux-arm64.tar.gz"
      sha256 "ae01bd4ecbabd17cc9bbfd093892decf12c7c815781281b4c0f114d041efc487"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.16/migrataur-v0.8.16-linux-amd64.tar.gz"
      sha256 "656f024928a48daa515d037edf4533035a48c96bba28b374f909f909ecebb971"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
