class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.21.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.21.0/farma-0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ae63b38259bd31d1d8fb5833d7957cc05ea72a7e525fc24a6c80ec63a5852fe"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.21.0/farma-0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "b40212c0b95f415fc863b2723073642bbcc7449abf364925575da1dea0ff4870"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.21.0/farma-0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03d8b52c1b40c7f391c068bb452d4b5baf1a7855ccb604cbe44a554c9490ab8f"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.21.0/farma-0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02716cd360c1d7e1850b5a75692396946d330ccaa2968ece1108086885b896f4"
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
