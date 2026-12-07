class Prexplainer < Formula
  desc "Code explainer and tour generator"
  homepage "https://prexplainer.com"
  version "0.11.9"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.9/prexplainer-v0.11.9-darwin-arm64.tar.gz"
      sha256 "ed6229e1e8f9b028bd3c5741d1f9b7e42a456f41dd958f67a43d83131ca63637"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.9/prexplainer-v0.11.9-darwin-x64.tar.gz"
      sha256 "7b06bffc817b0fd5db3aa9d773d948e13a44a2911799ee7ed932f69535accb40"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.9/prexplainer-v0.11.9-linux-arm64.tar.gz"
      sha256 "d5d3f5974822887dc43c0a38385615b0dbd333680c536f3114acf49de306b344"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/prexplainer/v0.11.9/prexplainer-v0.11.9-linux-amd64.tar.gz"
      sha256 "1ade80bd888cd963c3bb439dd8778225f97fd432302f087e0688ea1ae3d3fc05"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
