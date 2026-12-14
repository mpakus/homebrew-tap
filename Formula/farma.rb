class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.39.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.39.0/farma-0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "21503c5ccd57d8e2693c3028892fecfa9fdc73e41ff5f48ddb104955c817e275"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.39.0/farma-0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "c49c4644924b149beceeabac8e6de98779e0daed3b8f8e526d6beb23ed146cb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.39.0/farma-0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e77b9ac3be981e210279246ea7ec69c98fe814b7b2ff6503d5357ec3eb124a6b"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.39.0/farma-0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad1418224f1e24f264f850e5143799d6cf0cbf36270e86d77fe2a07a3428e176"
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
