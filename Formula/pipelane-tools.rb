class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.1.0/pipelane-tools-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "de5bc357492a8e8581d2e5db40a9c3b5c77dc6f8860d8971b2f377910022605c"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.1.0/pipelane-tools-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd79268ffbbea21b6881c3270f50bd27865e897cc22b8c476dad227e1440bdda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.1.0/pipelane-tools-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99e74cee3c983992620afd35803e5441dff90d32c343d2833d381b78b923d328"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.1.0/pipelane-tools-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a2e567025c06979a5340cff600a6e006ba7e1873238fb410a39ee2cb1a1b574"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
