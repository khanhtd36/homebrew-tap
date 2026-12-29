class Lazdo < Formula
  desc "Lazy Azure DevOps: pull requests, repos and pipelines in your terminal"
  homepage "https://github.com/khanhtd36/lazdo"
  version "0.2.47"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.47/lazdo_0.2.47_darwin_arm64.tar.gz"
      sha256 "1356dcb425f3c1a54fe4fed97913741c382ed3937b9d9676315b1da13ca60f96"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.47/lazdo_0.2.47_darwin_x86_64.tar.gz"
      sha256 "c5a58ed084f35349ea6ec92387c9247443b8f91355d8d77892b65de66a2b1079"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.47/lazdo_0.2.47_linux_arm64.tar.gz"
      sha256 "92bcbeb6f7858a314023140f2c5a17df90a6daf8958d656c35489401152f1246"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.47/lazdo_0.2.47_linux_x86_64.tar.gz"
      sha256 "37322289314e6dace4e5ce1d7314f80694c4a0eac8bd27b21dac335ca63741bd"
    end
  end

  def install
    bin.install "lazdo"
  end

  test do
    assert_match "lazdo", shell_output("#{bin}/lazdo --version")
  end
end
