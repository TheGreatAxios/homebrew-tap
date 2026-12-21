class Sitecheck < Formula
  desc "Fast, config-driven web health checks for HTTP, structured data, PageSpeed Insights, Lighthouse, and Google Search Console"
  homepage "https://github.com/TheGreatAxios/sitecheck"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.6.1/sitecheck-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "e5e07a83ef307fab92db408db620f3e8bd930f96b0eca2f23b15b62514451a1d"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.6.1/sitecheck-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "af78a28f4de040a84acc8d5250caa813735173cdea87fa4b506fc7572977e199"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.6.1/sitecheck-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0586f9b9501968716045c4d260c1335bbb40a2183def762095a2d58dcca9f4ba"
    end
  end

  def install
    bin.install "sitecheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sitecheck --version")
  end
end
