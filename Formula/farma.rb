class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.2.0/farma-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "091be380c53cb2d1f7d11b7e6b30503b6b370837f1305ee0a5ac499dc33d1a79"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.2.0/farma-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "c0d6212c5c93898882ba040196cf1acdf3c37d7cd24b33608795b22aeb3f3bd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.2.0/farma-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bb2aadc7fcafb035dcc01dd17c37f1bcd42a2b21e5e0a62b2cabda3f4363e5b"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.2.0/farma-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d63319ba4491cfd24ca04088603d45b7aeaf0601e3ec784c24eff022d38708d"
    end
  end

  def install
    bin.install "bin/farma"
    pkgshare.install "README.md", "CHANGELOG.md", "THIRD_PARTY.md", "build.json", "config", "docs", "licenses"
  end

  test do
    assert_equal "farma #{version}", shell_output("#{bin}/farma --version").strip
  end
end
