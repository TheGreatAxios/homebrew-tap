class Imgkit < Formula
  desc "Fast Rust image optimizer and web icon kit generator"
  homepage "https://github.com/TheGreatAxios/imgkit"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.2.1/imgkit-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "0c3c4de0616cf132618eb090f759551225edbd69a2c1b7129d5fab4d77ea9e6a"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.2.1/imgkit-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "13e0968f49e9779a4f89ab85faf8116e6b5ca843b27da377e185303e8384d3c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.2.1/imgkit-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5773062469d3125d6f39c810d222a0b117d32f849358eec621f241e38ec1379b"
    end
  end

  def install
    bin.install "imgkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/imgkit --version")
  end
end
