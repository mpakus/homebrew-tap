class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.31.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.31.0/farma-0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "18af3afdea65e960f15b21352b9342837ba1ec984714b871a3a65b2d5406ee90"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.31.0/farma-0.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "95c781e3058812cbb4e542b60e1b1a8fca43161f964c31d3441dab623dd80355"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.31.0/farma-0.31.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c8e6899d40eb36e97a98eb4c7efb68f1c077c4a2aed5dfef0fe741fc8ab3ed8"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.31.0/farma-0.31.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0c5d6146ca6b2beaf76fff4122f0885570dddf0e482e15ad7a7e71a54ecbf6c"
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
