class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.5.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.2/twenty-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "23e89b2d71db0944e07424d3344c1a4d2e1dbd447436030c13a59f103b17c05f"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.2/twenty-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "07565fdc859f822198d6e3103dc8c39746945544cc0a6a24f1169be86150c6d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.2/twenty-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c376da54d3b543aa643b85f484b87228bfb56f468753cce4bfa57d5f54c0dc3"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
