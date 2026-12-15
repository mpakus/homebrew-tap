class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.42.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.42.0/farma-0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "8a04233512c8d46921e4e026abd2cf4957acbc4d54430a83a9357fc95142a92b"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.42.0/farma-0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "8cfe0946a55a798164497beafa7883938b1c3c30ab14da6f20462ec1fb14707b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.42.0/farma-0.42.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df9013f7cae73aec0e326ae949c2079277ac93bc4accfbd8b8f70bc875041847"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.42.0/farma-0.42.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f29a9edd7e0822b91a92abd7f2bfcfbf261b815f94650928d62b8b44f9043de"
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
