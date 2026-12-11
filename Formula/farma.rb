class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.22.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.22.0/farma-0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "6f737f0bb96ef4fe6f6f71e88960d4ba79b729b6812f4d80b5994aad3975d7a9"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.22.0/farma-0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "c0be55970e769ffaa4501321448a127c029eb8b01566cf5dcb1cffec96ef703a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.22.0/farma-0.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8b15f3a46f178e1f7fd4f44a505bcf12c1a8b182746b4cb9768d7463d904f78"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.22.0/farma-0.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f9888cb462b4448e2b6a4a661b6a5713e0727e0c7c335f45fc03afa35782e4d"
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
