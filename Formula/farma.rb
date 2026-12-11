class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.23.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.23.0/farma-0.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "5c25860fa7a062fb528050aa895addfa0077f3bd210ed0f99bb5b4e788d28c3c"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.23.0/farma-0.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "a42925e6b3214ca070b5d007eefc40f0c40c3fdcd70b9f9566a95cb481823947"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.23.0/farma-0.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfa324a942964e9b41b57fcca7ef8345685048b3e4de3ac6da0ed8ed34c7ddea"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.23.0/farma-0.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3236f3c22428e4c9717585ba445356178312243ad041bd2cb5c0368e89f816a"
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
