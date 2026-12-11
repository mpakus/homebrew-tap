class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.28.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.28.0/farma-0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "b35834c4688970463c5389a0e10470f9123cb5b0ee0e5405c0c3ca8a860383ad"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.28.0/farma-0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "8994b56881ae723a788b5eceb4765b509c0da3810c49beeed24cee98866bdd87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.28.0/farma-0.28.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "713329711e235daf7842a8ccf096604401b84718b30b78600e64d6d618d1ab65"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.28.0/farma-0.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48d2662f64f6387ddef6d2a99256a4c662af1c01f7a0cbfd5b89fe1a6177d563"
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
