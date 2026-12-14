class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.36.1"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.36.1/farma-0.36.1-aarch64-apple-darwin.tar.gz"
      sha256 "fa7cdb45a00ce9e07fa94c66194a0d436ab8cce26306e30dc1c97541c23bc2f7"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.36.1/farma-0.36.1-x86_64-apple-darwin.tar.gz"
      sha256 "b33ccb609595b9bbd91509c3f4808e7ffd1346e0d53fd6c2abfc5c8e80c4ad71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.36.1/farma-0.36.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eebd25b163132ab935ee33fbdb0f6cbcaccdf4a2b3daff445d6d57c6710d1845"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.36.1/farma-0.36.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3ec645464e2f5aaf762218cf88f403bfc3b0157398708f19f43bfb61376adf3"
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
    assert_predicate pkgshare/"plugins/search-results/panel.sh", :executable? if version >= "0.26.0"
  end
end
