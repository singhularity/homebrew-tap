class Prexplainer < Formula
  desc "Narrated PR and code walkthrough generator"
  homepage "https://prexplainer.indieprise.com"
  version "0.14.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.14.0/prexplainer-v0.14.0-darwin-arm64.tar.gz"
      sha256 "7e64d3e3929971be7c61befa1bbb545984ac8dd2603894702c25c4ed19be521b"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.14.0/prexplainer-v0.14.0-darwin-x64.tar.gz"
      sha256 "9a20bd1801c228643c2e7fe1c948b0e7cfd26558fcf2f1cdfe3d241292022c06"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.14.0/prexplainer-v0.14.0-linux-arm64.tar.gz"
      sha256 "2f8bf906d9dfc59acc320851b3ae0fe2a6e186153a0cfa4a1dfcf48c2df5f50c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.14.0/prexplainer-v0.14.0-linux-amd64.tar.gz"
      sha256 "3699eb99f42a8e4cd957016e00c4a6cffa55ae431893bd571206b54abb362ac9"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
