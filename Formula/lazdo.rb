class Lazdo < Formula
  desc "Lazy Azure DevOps: pull requests, repos and pipelines in your terminal"
  homepage "https://github.com/khanhtd36/lazdo"
  version "0.2.48"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.48/lazdo_0.2.48_darwin_arm64.tar.gz"
      sha256 "ab486dfc08686ceee6839da50e3139263ad1f8505b9eae420f321de4728d80cd"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.48/lazdo_0.2.48_darwin_x86_64.tar.gz"
      sha256 "ecfc856743af72b3cb8ddde925919439f2327bfc59ff9f9641f0ba83e54fccae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.48/lazdo_0.2.48_linux_arm64.tar.gz"
      sha256 "776a5979d9618694cc820478f611298fefb7c0f482780b6e3b7fdefb7189486e"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.48/lazdo_0.2.48_linux_x86_64.tar.gz"
      sha256 "1af98521932c224ca80a47ce97d0fdcdd09656841dc12a29113e93b0dc6a3f5b"
    end
  end

  def install
    bin.install "lazdo"
  end

  test do
    assert_match "lazdo", shell_output("#{bin}/lazdo --version")
  end
end
