class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.6.0/pipelane-tools-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "b379aa639c532dd48f43966ad89bd2682aaa1cc17894e7df92c3d49f04af8580"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.6.0/pipelane-tools-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "1d60fcd9f5c35f91d9ebbf742f8abae5b7a18b4363c507c0cdf4380480f6ddb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.6.0/pipelane-tools-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "627a7dc6f33f582c0192ac4ea3a7ae8bf8ad2eb0d95c2071a61b0c502d618e31"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.6.0/pipelane-tools-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "593f30d62e3cae9a1c1ce78bb9208ed25e159340bfc5bd62a97e61efa0f8905e"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
