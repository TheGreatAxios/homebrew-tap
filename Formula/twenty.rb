class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.0/twenty-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "6d5b3f708c880a838bb339ca443020fe9d3baed1fb0c8a4187392d3b7c7b4ae4"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.0/twenty-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "7cd014c49112641b190845dc54e28ae28bff187a815bb6c1dc7ba44156daf1bf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.0/twenty-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56425cd7e682166b6a5e70e705060e1d1dd29099b7e9e988ff625d55a86f7db7"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
