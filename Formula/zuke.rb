class Zuke < Formula
  desc "Code-first, strongly-typed build automation for Deno"
  homepage "https://zuke.build"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.0/zuke-2.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "5450df1184663f783e03a92bc022bdf66d03afe08738883fafafb310211065ff"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.0/zuke-2.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "37e3ad832e08875fd1ae5aced1736cfdede32da2fb21e058b216be5cfd146d08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.0/zuke-2.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ffcea5ef70d4cb74f1a7c71e0122ef8218eee106951ee6e48d398a67361caa0"
    end

    on_intel do
      url "https://github.com/zuke-build/zuke/releases/download/cli-v2.16.0/zuke-2.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "245377ccb7188c60b6dd3441c634dd6402034f0454608fd8a5c957dcafdfbd2a"
    end
  end

  def install
    bin.install "zuke"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuke --version")
  end
end
