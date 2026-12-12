class Imgkit < Formula
  desc "Fast Rust image optimizer and web icon kit generator"
  homepage "https://github.com/TheGreatAxios/imgkit"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.2.0/imgkit-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c002258b0c642203862be5f604d30863cba0beb052221bbccd45c1d78f471bb3"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.2.0/imgkit-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "0ddb0974fe059ac7303444910f3d9b0957b73c116091a3f3e166a399a9b2f30b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.2.0/imgkit-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "669fa0fdd709337f6e302691b8144d672038e26793701ed3909e371d103b7695"
    end
  end

  def install
    bin.install "imgkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/imgkit --version")
  end
end
