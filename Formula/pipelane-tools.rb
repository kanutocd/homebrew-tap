class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.7.0/pipelane-tools-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "9c2a316efb249c2b065bf4cc169c0c079e27ebc4a2d201aa998bd9f1e5575c6a"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.7.0/pipelane-tools-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "95e67b6f7ad3c0bb2db23d948a479f3a38b20ab7d173f82f462de4fc09e5a5aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.7.0/pipelane-tools-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "003797e88eb8f3154922787051e9cd9c6f94abc31d06cabe8f6b896894971ce9"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.7.0/pipelane-tools-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e74d71d04783a5aa9f4041e27bf035478e45a63c6c0de898ae8f18cc2f2cf8d6"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
