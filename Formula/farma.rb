class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.30.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.30.0/farma-0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "fb1f7fcd53f41f06d16da56136b1a71586e5e5a79ff684757864b0ee2fdb4711"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.30.0/farma-0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "82a45485cb3ec49c85b895bf67a683eaca32b82b67d9ba7e99b8c2be825b303e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.30.0/farma-0.30.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a3eb7d618a694e9dde5808fdcc4bbb52e7abde276acf615fd860e1ea1cd350c"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.30.0/farma-0.30.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94acb5afc23458b972b6336bdef9fa9e1274e27ef0c4c7fb7e8e6b3b5cf1a582"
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
