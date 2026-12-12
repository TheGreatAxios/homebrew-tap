class Clearway < Formula
  desc "Fast, browser-agnostic, pure-Rust accessibility engine for HTML5 and DOM IR snapshots"
  homepage "https://github.com/TheGreatAxios/clearway"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.2.2/clearway-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "7b49519d3c8233f72faa9808634ea7dc5311f14239abd743bdacb042c0b49b3a"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.2.2/clearway-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "e20299e5450af0a0ed70c5ffc001e36fb3ded462a71e1a6eda1bcfea3ecec197"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.2.2/clearway-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71cdd5191c92b75c382e12c9d7f748e7eab2243315ae5f2f269aba9882bc3308"
    end
  end

  def install
    bin.install "clearway"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clearway --version")
  end
end
