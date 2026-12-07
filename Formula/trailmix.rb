class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.2.2/trailmix_0.2.2_darwin_arm64.tar.gz"
      sha256 "a593f5d894db7aad8e59d6d722eddad0c610530237eb821893f9aa6228ca5073"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.2.2/trailmix_0.2.2_darwin_amd64.tar.gz"
      sha256 "1a130963557ecf5c17523657192ed58b5639bea7570131e6841bb9080b36c49f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.2.2/trailmix_0.2.2_linux_arm64.tar.gz"
      sha256 "6106a77d10ba26e564dcdfa03cd9e6eb0d551a1d0f2d8c04fa246246e739bc15"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.2.2/trailmix_0.2.2_linux_amd64.tar.gz"
      sha256 "d76b67d34fea8c3edf0448a8e9a3d80376cbdd0cca2b38c33db429dd2aad38b9"
    end
  end

  def install
    bin.install "tmix"
    (share/"trailmix").install "skills"
  end

  test do
    assert_match "tmix v#{version}", shell_output("#{bin}/tmix --version")
    system bin/"tmix", "--vault", testpath/"vault", "init"
    assert_path_exists testpath/"vault/inbox"
  end
end
