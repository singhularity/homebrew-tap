class Keepmesane < Formula
  desc "Claude Code session manager"
  homepage "https://indieprise.com"
  version "0.4.11"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.11/keepmesane-v0.4.11-darwin-arm64.tar.gz"
      sha256 "a18a7ea429b306813472815644acd7ef8311375672ac055f5052417ca87c5241"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.11/keepmesane-v0.4.11-darwin-x64.tar.gz"
      sha256 "60d519fe65b5bce41ab2719608f255fb2c1e587c59e07ab233a6844702c404cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.11/keepmesane-v0.4.11-linux-arm64.tar.gz"
      sha256 "6f7b7f064d1c158a9a497e1d246116e1a1a624aedb1c693d823b4c72df0c0650"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/keepmesane/v0.4.11/keepmesane-v0.4.11-linux-amd64.tar.gz"
      sha256 "7e53cb5409b3b49bec3db50d51586f3e07741ce130f1c1d6415abccd78c93116"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
