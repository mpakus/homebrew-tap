class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.40.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.40.0/farma-0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "7fd96a284e7c2140ac50fed0e5cff20ebff1018ecd4f5dac8ba2504e4801b82b"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.40.0/farma-0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "55be126c0879fa417073ff023477f5e9c302551a3f20e63f6cc4232a1d062a0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.40.0/farma-0.40.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04709c4bb36c4ac9ee2c0cdb4bc649735227f18c4ad2222ec4ff431ff3b919c5"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.40.0/farma-0.40.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35b1ca7ec1ea83ce40a2473ff8463493ac967455e1022785308f00ab15158eda"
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
