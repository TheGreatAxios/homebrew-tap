class Clearway < Formula
  desc "Fast, browser-agnostic, pure-Rust accessibility engine for HTML5 and DOM IR snapshots"
  homepage "https://github.com/TheGreatAxios/clearway"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.2.1/clearway-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "692799d3585e9c9f56f20759058f1ecd6de0d88324c4c4d8f196d3727ab638d7"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.2.1/clearway-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "972c2ee68e9c38115c59737d6285f660b6761c67d5549554c9a3fa39f1dfae1c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.2.1/clearway-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c81e5075734c6e08c3e42d843ecef17e6fe02c6a12ee3d1c91cc47eeef70448"
    end
  end

  def install
    bin.install "clearway"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clearway --version")
  end
end
