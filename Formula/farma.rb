class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.18.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.18.0/farma-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "a6a132ef92fb3c7c7346fb0952d69b0c230a1ed2f6bf5702eeddc24bc708d211"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.18.0/farma-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "c910d4686b6e6f848c95f65924e821ef477509bd67af096b669ed950fd8f0938"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.18.0/farma-0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38bcb068bb142b9530291e4b611981965e4924d4a45112dabb0aa98d1349e6ee"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.18.0/farma-0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f9f086f6e0499e459181e7a0330e3aceb4ca38951bc83729c570b6dd47803ba"
    end
  end

  def install
    bin.install "bin/farma"
    pkgshare.install "share/farma/plugins" if File.directory?("share/farma/plugins")
    pkgshare.install "README.md", "CHANGELOG.md", "THIRD_PARTY.md", "build.json", "config", "docs", "licenses"
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
  end

  test do
    assert_equal "farma #{version}", shell_output("#{bin}/farma --version").strip
    assert_predicate pkgshare/"plugins/delimited/preview.py", :executable? if version >= "0.7.0"
  end
end
