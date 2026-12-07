class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.10"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.10/devsbill-v0.5.10-darwin-arm64.tar.gz"
      sha256 "6c1c8588f590e9d6c8463bafd7e61eb2f6c76ef337896f62576ba880bb8235da"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.10/devsbill-v0.5.10-darwin-x64.tar.gz"
      sha256 "dc9d419b1aa7fb8ee835828a908e5e5eb78cd5561c236d26bdefa1f1ff9b3c4c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.10/devsbill-v0.5.10-linux-arm64.tar.gz"
      sha256 "b44e6d6502ca0fdb768b52c4e1655eb397bb878b7540b7b791b971082320cac2"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.10/devsbill-v0.5.10-linux-amd64.tar.gz"
      sha256 "543681da230237e86c5cb207dc5320e47135dde58f45f009581fbd59cef9277d"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
