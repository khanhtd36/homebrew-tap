class LazygitKhanhtd36 < Formula
  desc "Simple terminal UI for git commands (khanhtd36's fork)"
  homepage "https://github.com/khanhtd36/lazygit"
  version "0.69.0"

  conflicts_with "lazygit", because: "both install a lazygit binary"

  on_macos do
    on_arm do
      url "https://github.com/khanhtd36/lazygit/releases/download/v0.69.0/lazygit_0.69.0_darwin_arm64.tar.gz"
      sha256 "57e6fe50e24e5df0ffa97941d2568e7e39f7f3396e81608e4d0694b3d453f923"
    end
    on_intel do
      url "https://github.com/khanhtd36/lazygit/releases/download/v0.69.0/lazygit_0.69.0_darwin_x86_64.tar.gz"
      sha256 "a024a23d8e6380655386f33572b37c919a8350f111c336a82815ffffdb012309"
    end
  end

  def install
    bin.install "lazygit"
  end

  test do
    assert_match "lazygit", shell_output("#{bin}/lazygit --help")
  end
end
