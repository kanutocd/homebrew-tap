class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.4.0/pipelane-tools-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "1513e7d8421844045a3937dd77ebc1b9469a831d189824f1438f3e839b804b19"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.4.0/pipelane-tools-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "25be136cffa15d87b7288f24cca8d4c6887621fe3b333ffe13d5229b8d5f9047"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.4.0/pipelane-tools-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fdd2715d6add779886d9d45020e11109be2d3fc8b241f788ec9009d3bc6e6c3"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.4.0/pipelane-tools-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14951369f090259cdca04482bb05b27d5f9aa34133e2f09b021861651961bd5c"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
