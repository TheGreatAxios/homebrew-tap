class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.5.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.1/twenty-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "1c5acb0cdcecdc5d8025e719ca53b63c56342a69aea00a565ad9fe9a75bed4d0"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.1/twenty-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "0d361f474b6c6d5d8c3c41733681073c459dcf373096287d1269e7f85e8861ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.5.1/twenty-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e02b166acac503dd695f9ddb6af157757dd44ee41b59d2dbe7953bfe912f622"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
