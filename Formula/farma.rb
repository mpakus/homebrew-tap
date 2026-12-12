class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.35.1"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.35.1/farma-0.35.1-aarch64-apple-darwin.tar.gz"
      sha256 "2e129d4011a70598f3e75a45a1ce1b243f720d75ee4d624ce0e50505c249f5e9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.35.1/farma-0.35.1-x86_64-apple-darwin.tar.gz"
      sha256 "f94d2370f0102bfb7726ac2f9d88372e1105bec6a0a0bcbabfd9f1d228f2fbf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.35.1/farma-0.35.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0675b09993168080d4e29eb16c769f4db57fe5845fa53324cc84f1521123fd64"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.35.1/farma-0.35.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "328001c848425c082d90070d7b04c5d90a7aef2c6a8a65d5d20fdadc159675f3"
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
