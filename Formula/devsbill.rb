class Devsbill < Formula
  desc "Multi-cloud cost tracker with IaC scanning"
  homepage "https://devsbill.com"
  version "0.5.8"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.8/devsbill-v0.5.8-darwin-arm64.tar.gz"
      sha256 "c1aa6efaa05c7be1c90c82d010180b5ed655ccab54d57a6279958276cc5e444a"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.8/devsbill-v0.5.8-darwin-x64.tar.gz"
      sha256 "baae088e7efa4e4aa59754b324d33429bd524ed14a5dfb63212b011a26def275"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.8/devsbill-v0.5.8-linux-arm64.tar.gz"
      sha256 "e456e79e540aa43f0d63220d3e6edbba886ead7bc02bea752f6ab85bbe1d78eb"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/devsbill/v0.5.8/devsbill-v0.5.8-linux-amd64.tar.gz"
      sha256 "a35aab2abc524ad8b41fce443b7fce6afa496be3d3389611fc0e6134449af650"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
    bin.install_symlink "dbill" => "devsbill"
  end
end
