class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.2.0/pipelane-tools-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "92fae6d6d58fee4afe3a7c16230d8f4e4341562b9578ed5495c957c94210b94f"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.2.0/pipelane-tools-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "84e9a683380e281ee36c6aa3ad4c825d79ca6d02551eea06cd752bb80145694b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.2.0/pipelane-tools-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1ab8329916d41bf10dd640a18593e7c7d1d66a955df27f1fb0d16dc179ce537"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.2.0/pipelane-tools-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73b0816788f2dfd55fbf2490e4128e8e35ead9e80ff30a58dd47963c412dc6ee"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
