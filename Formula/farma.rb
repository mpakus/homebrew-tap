class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.24.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.24.0/farma-0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "35402f7c6549a290e0d573b5e5a5d671d04dd71ce5df4c6dfbb5244da936f1c9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.24.0/farma-0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "22a0fd9d03f2ae1a8f62a7a6ae59948857fc56cd2cd21c5cacb76330b009afb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.24.0/farma-0.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ca70b617cde1749ab75b8079b42950d492c1dcdf4ffcdf80c7e27a439f3bad9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.24.0/farma-0.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdea244e2a806384be06e8d3a8f405b68c800b3519f00ad3ed74199eae80021b"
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
