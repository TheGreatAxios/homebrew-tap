class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.3.2/twenty-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "533fb4af4bf5b0b587b35c4ed7cdef7e5a8f490fafe932b9f51fe684464870f9"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.3.2/twenty-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "29c1d03f96b19d8b505642b7c1c6008ca52b77be277e4dad87367c9276aa9124"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.3.2/twenty-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1225f63947726cdc7d5b877af002f69c6419302d418304fbacca73b522b9f15"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
