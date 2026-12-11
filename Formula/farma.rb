class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.29.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.29.0/farma-0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "81bf6755755bdd63832abebbf8562f14e1b37902c96c999c7e5fecbc138395c4"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.29.0/farma-0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "618258e1cb1b723bcb2d15369368c32ec0f45218d5b089b5b1f13608edea5df7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.29.0/farma-0.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "462e6e2c95bdc1fba961abd164710234998d1a304dd592ef36069a179e69b9bb"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.29.0/farma-0.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5a0f710e1ac8e4f2f93f5c423f2e942a05f6384733a41445b0486f84a5fccd4"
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
