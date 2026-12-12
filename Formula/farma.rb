class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.32.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.32.0/farma-0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "cb6a49da86e52dee4a001240fb03fa69150d3c54e42935463197ea6ce61c5525"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.32.0/farma-0.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "fce3db29402c349bb010e6d6989fc2409701eaeb536f5140a4f49229d1429494"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.32.0/farma-0.32.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce3078ec82ce6df0678dd3bf1fd9e70c928cf6d9c9583838bc7f0f36cf454e9f"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.32.0/farma-0.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4dafa9cfdd631070655b5280bb8a915065622d25d5d07cefcc848996e4f9220"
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
