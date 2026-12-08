class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.0/zuke-2.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "a0bf9565dff728defb88dc0b06e0bcd8f0d198424d6d0b203bfffaf29128f7db"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.0/zuke-2.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "30cd677be59687993add17b92e7ad7c80c6390db2970f863dc0830e54e14a301"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.0/zuke-2.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d30ca718b979da97342bf8c03bfe5799cea6749d69a57493dc0a89469a82d60"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.15.0/zuke-2.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffbd0be55862ea781e4de0c8fdfb6c2c959d83972690fd9a0f704438cebea2f0"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
