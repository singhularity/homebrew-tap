class Migrataur < Formula
  desc "3-tier code migration agent"
  homepage "https://migrataur.com"
  version "0.8.15"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.15/migrataur-v0.8.15-darwin-arm64.tar.gz"
      sha256 "8090f20b6a20dd2e4d975515735a5edcbf7f32499dab1c854fbf7ce3cc415ee4"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.15/migrataur-v0.8.15-darwin-x64.tar.gz"
      sha256 "a16b8a483529f97cb12baba0fdb2fd0755799279125b1d81e490c4516ecad879"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.15/migrataur-v0.8.15-linux-arm64.tar.gz"
      sha256 "c9cd1be7b7f20076070db59247fb18738b6333d792d6db617b6bc04ffd9fae2b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/migrataur/v0.8.15/migrataur-v0.8.15-linux-amd64.tar.gz"
      sha256 "ac4cad2b6477af248a7f3df82c756224a51c5a08a36cb56c1dd83bdae2a64bf1"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
