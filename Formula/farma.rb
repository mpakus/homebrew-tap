class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.44.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.44.0/farma-0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "cadb406ffe05440b7d299dbd0f485d2d445e0d5019d8f28b1d8ae42ca3d367aa"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.44.0/farma-0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "e375231f4758dd71245043d00f22c9a0dbc2084da6100190bdcd2cf36fd71002"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.44.0/farma-0.44.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b05f379f0d40effad14cdc02f73f3f227d7821f3f6aedae303e925e6708b3a0"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.44.0/farma-0.44.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59494594ce2bfe0c1daaf27a1d75031e4f2107dea67448986511db80cca3cc3e"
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
