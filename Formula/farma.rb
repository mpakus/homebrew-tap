class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.37.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.37.0/farma-0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "3e3f169ad5f464f3f0297c4bf30fba8aa91125eda7441b03b74f32628f2d2105"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.37.0/farma-0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "bd9dbacf02454d28b906f27948305059ddc8b0853b2a5132ff2ad26ebbef0a78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.37.0/farma-0.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f090b414ffdbdd11be14ab1671ab630d4683b7a520c2d604807be62944fb25c8"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.37.0/farma-0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e7cf92b0a5be259ca3763ddb6b527b9ee0b9bc65ad221361bcc54592be3a7b3"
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
