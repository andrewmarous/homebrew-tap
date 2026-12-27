class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.3/trailmix_0.3.3_darwin_arm64.tar.gz"
      sha256 "afaa339236f32f583ea2aceb0d9e9537d698f550b4994a68338adee5d80285ca"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.3/trailmix_0.3.3_darwin_amd64.tar.gz"
      sha256 "662e0ef72d54d0d038a0f6f44a850e107db30bd100a5ffc8b3b70162bb8a24e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.3/trailmix_0.3.3_linux_arm64.tar.gz"
      sha256 "7cd1f5c5a778ef2d12b5e782ffd18f2d015c70251c303c25652f591d1772ec6b"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.3/trailmix_0.3.3_linux_amd64.tar.gz"
      sha256 "e155bf33abf53cbbc59cd92228b96d9bb0cfa63ee8f4b6617cded3edbd1413aa"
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
