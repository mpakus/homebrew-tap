class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.25.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.25.0/farma-0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "3bf457f186f074e6fe609f0563ef097892b372aeb4ae1a960ea9658526ccf496"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.25.0/farma-0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "e47fab17c14d949d8b22fd941878b157ad1819fe0f33ef67db25d377549eaf68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.25.0/farma-0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d85dd89b543bb8a9f0d2d7a961e1c21c6f1c10db7c84efc07f1de0823f63d0e5"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.25.0/farma-0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f686cdaf7613f7549c2007186b665538c8c65a0cd47b4b7f39a6f4d3907d7793"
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
