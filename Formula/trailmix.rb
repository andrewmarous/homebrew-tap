class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.2/trailmix_0.3.2_darwin_arm64.tar.gz"
      sha256 "421664f87d3e8c20df6d3f6c950e63581f66551cd374fc0ca00432ddbc35b0e5"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.2/trailmix_0.3.2_darwin_amd64.tar.gz"
      sha256 "80ed81e60f70fead028724bd4fa1f8bec9f3678facbcf4d14d0ff6b3c10b4a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.2/trailmix_0.3.2_linux_arm64.tar.gz"
      sha256 "0150fd5717c4351dce2d2b71863783ce699eb42ca9be125feb07d1064ec1f4d7"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.2/trailmix_0.3.2_linux_amd64.tar.gz"
      sha256 "3b30c95220aacf0d9c1994963b1daec6cde186c9d5970923142268047a4cb606"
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
