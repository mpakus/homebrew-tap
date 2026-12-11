class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.27.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.27.0/farma-0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "e08db2ad87824a1eeb4d54ab2f72196a36a3e158c19db5dfa9f1fe2247572b21"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.27.0/farma-0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "3a38aee85eff558767396a21563633bffdadcff9ec3b91fb79cfdad54bd06510"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.27.0/farma-0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "551a21634e2209f8247cb5ebf1bdb3f9186ee3f6e515342bf214a264f502e81f"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.27.0/farma-0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5229afb659019de6099cf37f99d08f398bb592ed6d81f02eac2ade98315bf08"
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
