class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.41.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.41.0/farma-0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "b64a2854bfb34def2eab4bb42cd7445c80cea473ebdbb5dc76d0c94f606dd3a9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.41.0/farma-0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "c97bf56ad335f5dfd7e5178ba282c118f5ce8a80f6377d24ad5ca86481c4a490"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.41.0/farma-0.41.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "adada9083d146bedd554c6fed9f395480943b5aca75e36dbba210106ec38de7c"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.41.0/farma-0.41.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39c84269ef37d2d41195eab67567d7a96b289a9b2d67570979fe89e105625ee3"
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
