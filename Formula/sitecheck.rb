class Sitecheck < Formula
  desc "Fast, config-driven web health checks for HTTP, structured data, PageSpeed Insights, Lighthouse, and Google Search Console"
  homepage "https://github.com/TheGreatAxios/sitecheck"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.5.0/sitecheck-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c9623e17b27980507b0a6a9b98ab4360730daf27052c4f88b41287824101e5a2"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.5.0/sitecheck-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "861f941e77f0eca55fa571195ca32fe84a024eb576e46dd76c752e00d4f0b3bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.5.0/sitecheck-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "582967b1b522be39b1520b325f86d997c13d596da89a5dd54cf82ab073186364"
    end
  end

  def install
    bin.install "sitecheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sitecheck --version")
  end
end
