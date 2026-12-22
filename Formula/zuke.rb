class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.1/zuke-2.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "c1e36af3241a84d896a3d4fae54112be86c770f879e7ca1a77e0ab89f9553b09"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.1/zuke-2.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "e5e77358fb2106c2cd3fa06902dd33f5a13de7a27778fa2c7dbadb570049314e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.1/zuke-2.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eddbd8d52ac77f9d75e8d08124af8bcc787802f1e198833614786d746a92f31c"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.21.1/zuke-2.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "623f08f8c0ab945de96ab24918123311aed221aa89b2bd1bd04ff618979808d8"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
