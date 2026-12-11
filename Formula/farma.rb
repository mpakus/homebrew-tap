class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.26.1"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.26.1/farma-0.26.1-aarch64-apple-darwin.tar.gz"
      sha256 "5e6ccbb6a193bce3ad2126ebd1db4fb7b62cc8c3569333186f34021d49f2dcb9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.26.1/farma-0.26.1-x86_64-apple-darwin.tar.gz"
      sha256 "940d52019f9bdafa5d052d76c56d93b54b5e70cdc2a73fb0f38c5b8bf7818983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.26.1/farma-0.26.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09632da39b80bf9160ae6ac7e78426e5ffb7f9236b1e271dfbc0f73a9b5b3e27"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.26.1/farma-0.26.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8af2154cbc6767f9ee28a100502719d1830b72296bb7ac774373867c4c28747"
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
