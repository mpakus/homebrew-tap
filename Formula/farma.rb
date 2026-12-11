class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.19.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.19.0/farma-0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "e4455e1379eb9d6b2f2501cc27ed8613d3a760440c50478dfb1ec5f441b8e908"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.19.0/farma-0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "b2c37bde63903b43b78a969ceb4becb900864ae382e4d3cf036257e0cae75c5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.19.0/farma-0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15dbb07e225abcfa56d0a7f18fbeba71dda9dfd27815c460027dbebe6f80a598"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.19.0/farma-0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78d5f5717b179841f5d4b957ff39d4066537fafada5d9aa55b80cf54ad3db822"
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
