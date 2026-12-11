class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.3.1/twenty-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "2c1bf80bba0e4dc9c1d1be7118ca8703209e65a55aa8b4bd8eb8a0d9bc49e9c5"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.3.1/twenty-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "1113cfb281d4877da840f023100e28d2c8cbcb3695e509e95dbfed1d4ebd3ada"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.3.1/twenty-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af77d081dcfc448b4713974a3cc5c1fdf38c07444130d7a1f0be66816f0d1be4"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
