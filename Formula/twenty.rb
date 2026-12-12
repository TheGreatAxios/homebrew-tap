class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.4.0/twenty-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "a94510accf3b96546caee3c9b8b27777e330d7c37fe00ce1455ca98d1fad00eb"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.4.0/twenty-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "38c27c2ccda491203d9d8dc2ee040bd948b396271ca82702a099e8162b216f3c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.4.0/twenty-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "167f61f58c966c9abdb4f6e9a5e50bb817a487b7fe780604c375285e2fcd823c"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
