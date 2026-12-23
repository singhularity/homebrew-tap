class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.indieprise.com"
  version "0.6.2"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.2/devsbill-v0.6.2-darwin-arm64.tar.gz"
      sha256 "d8c6a67b7a20caf0ca29981b9fe2918e8984aa2ce432af1b9228049365590f2c"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.2/devsbill-v0.6.2-darwin-x64.tar.gz"
      sha256 "91ac1f842387277d58e8e25b6c5cedab167039a75975c5f3ebf32944a43b8f61"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.2/devsbill-v0.6.2-linux-arm64.tar.gz"
      sha256 "7c2d6e2b5a4a093f15e078dc17debcb0bae666ef74413ca3afc7f8895e5e882e"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.6.2/devsbill-v0.6.2-linux-amd64.tar.gz"
      sha256 "9c9d7196896f9e038f3e214d85a68a6d8482286c68488718a0c5e4b226d417bb"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
