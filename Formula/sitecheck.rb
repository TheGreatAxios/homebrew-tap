class Sitecheck < Formula
  desc "Fast, config-driven web health checks for HTTP, structured data, PageSpeed Insights, Lighthouse, and Google Search Console"
  homepage "https://github.com/TheGreatAxios/sitecheck"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.4.1/sitecheck-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "04da1dced8a20bbbe60a7f3851d9632dfb6c21db4457016b32dc763834687a45"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.4.1/sitecheck-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "dc19233c0eec3d02f74299fade9d1b70153ba0a272899ee52fadf629bfd7c457"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/sitecheck/releases/download/v0.4.1/sitecheck-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1aebeda071406c4d68e9a4dadf8795a7767da5baeb319374ae870ce3c7d4be6a"
    end
  end

  def install
    bin.install "sitecheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sitecheck --version")
  end
end
