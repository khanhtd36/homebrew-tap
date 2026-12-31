class Lazdo < Formula
  desc "Lazy Azure DevOps: pull requests, repos and pipelines in your terminal"
  homepage "https://github.com/khanhtd36/lazdo"
  version "0.2.49"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.49/lazdo_0.2.49_darwin_arm64.tar.gz"
      sha256 "56e3d6b38399f0a22a69d6fb8cb9a04f701c13b30b2ebeee713987c6844456eb"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.49/lazdo_0.2.49_darwin_x86_64.tar.gz"
      sha256 "ed084ef75aaa72bc689b6d652dce930f63b0c1cc538f424ea066ea9569898166"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.49/lazdo_0.2.49_linux_arm64.tar.gz"
      sha256 "a2a5ec00b93167acd5a16aafffa759acd4d5f3b9e0250240fd42c987360775c3"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazdo/releases/download/v0.2.49/lazdo_0.2.49_linux_x86_64.tar.gz"
      sha256 "ca2bc00b890f4838a92f5366cccc26fe56c7e2b6c410ea6efe41ecb4ec7c7270"
    end
  end

  def install
    bin.install "lazdo"
  end

  test do
    assert_match "lazdo", shell_output("#{bin}/lazdo --version")
  end
end
