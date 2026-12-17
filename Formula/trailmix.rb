class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.0/trailmix_0.3.0_darwin_arm64.tar.gz"
      sha256 "2a544de6c4630c6328191336187e5ab0c098b0718626653866aa99e2ce00b6d7"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.0/trailmix_0.3.0_darwin_amd64.tar.gz"
      sha256 "f8b193d99ace1c95058c40bd27479ec6f13b8c89a89b3837daae7392ede23df7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.0/trailmix_0.3.0_linux_arm64.tar.gz"
      sha256 "a73886b35c6f8126c6f9ded11cb70357561b0ec301d8e39a775303a704215329"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.0/trailmix_0.3.0_linux_amd64.tar.gz"
      sha256 "5d10c563b32844c1788e070f44208d5078204687999aeb05513706233e2fded9"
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
