class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.5/trailmix_0.3.5_darwin_arm64.tar.gz"
      sha256 "c3702e5db2555208873926ce4c7586c5cf7124ad43491303814ef412edc7d1e9"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.5/trailmix_0.3.5_darwin_amd64.tar.gz"
      sha256 "a49928438373b8f9765eb984d1a6e33a8a51f84d98b146a3c2a4e44419701d6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.5/trailmix_0.3.5_linux_arm64.tar.gz"
      sha256 "0f39c10da70da93880a3ae5b4d048d81534feb87c77c7f7a2f4b26660196ce26"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.5/trailmix_0.3.5_linux_amd64.tar.gz"
      sha256 "f2f472c804e01620312179f8aff45f3a71f676afae1c4eec6e1e5c46172e43a5"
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
