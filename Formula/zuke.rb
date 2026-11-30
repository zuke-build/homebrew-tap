class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.11.0/zuke-2.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "d8fcd35276ea627a1afb69094f0523731dc59b977b7715e01ebd91378b0371e3"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.11.0/zuke-2.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "20ee37e73d0b50eb20ba23d9c90b26d13c7f30d4954dbec39eaa6d24425a1575"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.11.0/zuke-2.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dc10ae2b7dc72d5de90cde9ca5955308808c754cc13596985dd9352b4aeb733"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.11.0/zuke-2.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ac7ee984e481b07a8f4cbc7ca41d0e296180c2c425bbc53e09122928ef25626"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
