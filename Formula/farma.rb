class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.26.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.26.0/farma-0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "00954008d72622b616a7ae0133485624faf255b157f3dd8783ae230e59fb0a0f"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.26.0/farma-0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "c9c13099b44752790f4847bc5582ce946109a72c74f5ec3ba5e9406815be6444"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.26.0/farma-0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f90032f4772e3de559ae9f7eba5b2843873249e446920dc3c4148716733980f9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.26.0/farma-0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0cfda2ca160a48f991cb5fb78ac7477d6454fffeac3096350d1595b051945ea"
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
