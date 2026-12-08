class Prexplainer < Formula
  desc "Narrated PR and code walkthrough generator"
  homepage "https://prexplainer.com"
  version "0.12.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.12.0/prexplainer-v0.12.0-darwin-arm64.tar.gz"
      sha256 "809ec0e83946b1f5962baf93496fd606108709506e7e73df1cba649001bfb6b3"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.12.0/prexplainer-v0.12.0-darwin-x64.tar.gz"
      sha256 "8ec9e8ba8c8cc54e1f65e68846608e0757090418c66220b2d81c2936afe45f0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.12.0/prexplainer-v0.12.0-linux-arm64.tar.gz"
      sha256 "308c380b06cf439ca6545269463d92d16bed174edd4b90fed55aa0fc0ef0b93c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.12.0/prexplainer-v0.12.0-linux-amd64.tar.gz"
      sha256 "7b596838a34d4f58f9e2cb2bb1b1b589ac875c7f6fcc348af4a442a0bac8eb1e"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
