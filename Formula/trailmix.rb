class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.4/trailmix_0.3.4_darwin_arm64.tar.gz"
      sha256 "db56f3589ccd1e52e87bfa57039510c5fcfbf6bf7bb4495292302d0b0cbd4f8c"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.4/trailmix_0.3.4_darwin_amd64.tar.gz"
      sha256 "ddc391ed7c2c03a3cc3ca26250fe3cda4212a1a7e618c221ee91d2d6c0f5909d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.4/trailmix_0.3.4_linux_arm64.tar.gz"
      sha256 "e721e4a027042d0f9744791184250f50865caa61f20689d9a144a1dd2969c815"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.4/trailmix_0.3.4_linux_amd64.tar.gz"
      sha256 "0f619d124f8c67445cc2ccc3d084f50e3c1b503d2a5e8653e8300366cd4de4f3"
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
