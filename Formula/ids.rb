class Ids < Formula
  desc "Portfolio operations platform for serial builders"
  homepage "https://indieprise.com"
  version "0.15.0"
  license "Proprietary"

  depends_on "singhularity/tap/indieprise-auth"

  on_macos do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.15.0/ids-v0.15.0-darwin-arm64.tar.gz"
      sha256 "d224acedaac51ba5e1ffe7e5c977da48df124ab04fa90026976031177aebe2dd"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.15.0/ids-v0.15.0-darwin-x64.tar.gz"
      sha256 "785d16ae8a3f5f1e0753efe5025fe677b1ed0c276c0122b00bd85c10f385969f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.15.0/ids-v0.15.0-linux-arm64.tar.gz"
      sha256 "f8f5882726e0e3536ff4a22c954ded9a5450c0e4b6788778b5ad801f384b65ef"
    else
      url "https://pub-6960894e747c4eacaf9e78494e0c9286.r2.dev/ids/v0.15.0/ids-v0.15.0-linux-amd64.tar.gz"
      sha256 "60998f90777180df95a2f4033c87e5056e59bbadfe4c00078d94be579af18be0"
    end
  end

  def install
    bin.install Dir["*"].reject { |f| File.basename(f) == "indieprise-auth" }
  end
end
