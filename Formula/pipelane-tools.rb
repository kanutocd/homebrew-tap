class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.5.0/pipelane-tools-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "0c74fec630597cbb384972113fa255c69c306ab8def8990f730363e0afbb0c8c"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.5.0/pipelane-tools-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "2a9735bed16f089af2d4541557e9f9edfea2b408eb6b4c382a7785da736b1a87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.5.0/pipelane-tools-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6066040a62324beeacad13702fcd5150d6d3dd87519c6eeba9cf8835d111f29"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.5.0/pipelane-tools-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dae18419c54215a8b6c5270ce3620a85b80357e0db5b2abcf533bda055170933"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
