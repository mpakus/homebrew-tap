class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.14.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.14.0/farma-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ea4cbeece5c71ec35e753c0f58a08c7a18d12fa6bc0bbc19483f25d9c0fe397"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.14.0/farma-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "ded8534e59924ab1500f7b44b29d18713fd253dfa42d1356bf87a27aa8d2ba92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.14.0/farma-0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6fa8f7943bf37b97b4c3d946344f8c47767f6edc7cb9f9738560ba1f2a8619a"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.14.0/farma-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec4ad30d63c28920e70c90dc33f6fecbed2247bced79bd77647a208dedf60d1e"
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
