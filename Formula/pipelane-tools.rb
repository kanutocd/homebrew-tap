class PipelaneTools < Formula
  desc "Parallel cat, grep and statistics for plain and gzip logs"
  homepage "https://github.com/kanutocd/pipelane-tools"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.3.0/pipelane-tools-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "9fe1f0d8f88a4049717e189268d882f556eed3f56dd92f8cc95c12301d9dc624"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.3.0/pipelane-tools-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "2948d1d1363556ab3cd3e607a3df07c34b9700dd99b7946aedb6b190bed42c29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.3.0/pipelane-tools-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "206b9802c2f1d83a98f1aa501054b9a7c3f7bd28df1e857cb6de40730ab3d519"
    end
    on_intel do
      url "https://github.com/kanutocd/pipelane-tools/releases/download/v0.3.0/pipelane-tools-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e813880af3944d96c4a08076a22de19b4e68078541bb67d758fb22c07e1204d4"
    end
  end

  def install
    bin.install "pl-cat", "pl-grep", "pl-stat"
  end

  test do
    assert_equal "count\n1\n", pipe_output("#{bin}/pl-stat count", "x\n")
  end
end
