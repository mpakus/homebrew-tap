class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.20.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.20.0/farma-0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "3c0b97dcd4b008b43ee76cb2c459e86cc748489bda4a9a9b5844e702472b6a4d"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.20.0/farma-0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6facf64430d3afbc1b3257c6968eb5093f69e0261e92239aab5e1aff2a09a0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.20.0/farma-0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd577e0f194c442dc6cf139e247913203ea4978f729843387d1638d7fc4abf36"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.20.0/farma-0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e636cb74cf42477965102999e87b72e543c9fae375c616ba904fb02615bb07a"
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
