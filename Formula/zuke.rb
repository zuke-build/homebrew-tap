class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.0/zuke-2.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "4ab615377d88b90136115f6be6721db9e19aba6ce6e4454a6db26ef751219f4f"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.0/zuke-2.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "39fde8740923a49916ba3854342aa1e7e57a73a37be7c23566dbf40444b50c80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.0/zuke-2.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27f4ca080680b200226f0fe1be3a8b367e8ad9c0b575b4d0d167daed52116bc8"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.13.0/zuke-2.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7e661ac3820b1ac1c6dfde35132cf659534260611c23210efc429d996f065d2"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
