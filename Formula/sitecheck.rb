class Sitecheck < Formula
  desc "Fast, config-driven web health checks for HTTP, structured data, PageSpeed Insights, Lighthouse, and Google Search Console"
  homepage "https://github.com/TheGreatAxios/sitecheck"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.6.0/sitecheck-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "bbf96f01b4880da78d4167960e346fd1434e751c31ba09cd29fc57ad266fcf8b"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.6.0/sitecheck-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "22826a658d6e84be65b5c1651b86357484da4ffd89ebf11d477155c64417c084"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.6.0/sitecheck-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "995dd43ff7bc168336bf04e3b60d931869263b5f3d4147a5b10714e9d33fcb6b"
    end
  end

  def install
    bin.install "sitecheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sitecheck --version")
  end
end
