class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.43.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.43.0/farma-0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "54b96540c8f8b0904a8435805eb8e93861cc58d3d16f98a7339298603580e365"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.43.0/farma-0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "e99149866a53cdb24643b3d78ed1fb697f7a9f9b57375c19a4fa4e67b3e022e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.43.0/farma-0.43.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10eb5c125e03179767ce567d52971624e7b1fa784a9692c74373b4ee39dc11f3"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.43.0/farma-0.43.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b228c5cd203e26320c1d71d65fcffcda433d44f56e39a5f12ad0c23a9030a4f"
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
