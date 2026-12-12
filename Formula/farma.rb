class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.36.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.36.0/farma-0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "cc4d44f425f86e6684f8c7fbb3fd65b5bea80f554db023042dc086e73df3f368"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.36.0/farma-0.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "df284a052cd01a8d6a980cf0ba8019b7367633b153911f49078194c8bbdcb48f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.36.0/farma-0.36.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35c7158d0b5ae3021cc25301d6fe4acfb549018536b8a25516eb7542fccd981c"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.36.0/farma-0.36.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7402f136ee7866e8a84c3ddf7c2fd9e09496c927ab2fad293eff69b6afe4b85"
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
