class Trailmix < Formula
  desc "Shared Markdown memory for AI agents"
  homepage "https://github.com/andrewmarous/trailmix"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.1/trailmix_0.3.1_darwin_arm64.tar.gz"
      sha256 "50dbd9c0f2c55e7802a36a39686dc76ef5b96d21882e88b67fbdc1505a5d1e07"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.1/trailmix_0.3.1_darwin_amd64.tar.gz"
      sha256 "bd9ccee6bfe6c61dc807dc0b53c540fa1dcffa9fe075fae19d870d1ffdef459b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.1/trailmix_0.3.1_linux_arm64.tar.gz"
      sha256 "4d71c0197f61fa159f82e8ffe27493ea3ae7176027ee2bba9d343272eda154d0"
    end
    on_intel do
      url "https://github.com/andrewmarous/trailmix/releases/download/v0.3.1/trailmix_0.3.1_linux_amd64.tar.gz"
      sha256 "4fc312a732b24e296a2e10618f1cb73bf4b574a2cfd8ead4c75e6a33782b3d66"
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
