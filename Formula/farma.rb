class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.33.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.33.0/farma-0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "ea6348923ddfdc2bdaf903ea8364cfa845444c24d6614adef76c517f54cd5346"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.33.0/farma-0.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "022e111bb62b1f37ab970e69a3e9e03f6b155d1b7eb0e2e1a2caa07d3339d05a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.33.0/farma-0.33.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbb7829f0f63f98a3e0d3487726e61cdb2d48c957d757d1d5a5b36cfa1b6f307"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.33.0/farma-0.33.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1310b20166fdce71515c485badcbdb0074d9e79bd23457484ec85e17f4f37bd"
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
