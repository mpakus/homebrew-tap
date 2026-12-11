class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.15.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.15.0/farma-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9122b64877e12eef7f1b6f9ef31f78d9e7b402b82bafa4e4e50d4d45e676e2c"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.15.0/farma-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "e3a2ab069b4043f3131fa95e0f65a45bbc8d91e1fa2538b1aa514ea0333522b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.15.0/farma-0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8a0ad21093b1f656f1265cdd510d7178ed83f17d393dbc1195382a4f1169fd6"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.15.0/farma-0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08561cc7792b2213fb089d3c574c26619f4f43b366e18bd51db1ebb467c085cf"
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
