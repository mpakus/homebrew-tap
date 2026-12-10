class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.7.0/farma-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "354d4a91712e6f04b4955e17ab529b6701351bc6ce1295d3b2b473fca722e091"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.7.0/farma-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "30501f9ce10e62b46b052288051c522f0c3919682c25d2d4b3463eb3c9d603fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.7.0/farma-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c34b4dd10a2a3647c12a4048a4fa1c83ee9f803c50efb172645e246dcc91b6e4"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.7.0/farma-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77040fc6d989f444a20b70fc8eeff60a12d644dadb04c8e93b783e8ba3b922d9"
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
