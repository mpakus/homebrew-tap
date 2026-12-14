class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.38.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.38.0/farma-0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "aa5189a1af5fe966e8013ed913e9376592fd3083551495d5cdd9a3ac32f8ecef"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.38.0/farma-0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef3c0259a20de76931b7dbc0c605f2c45b9bbc52d3a5fa200a13df7ad0f6e7de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.38.0/farma-0.38.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98a7789addb9c10ebb85303c4382c9b3ccf1ba438f1d964f6b658295a4233421"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.38.0/farma-0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c9ab17cbfc37173241ee926c153ddd2f05d97f409884c50fc1d73934f1e27af"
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
