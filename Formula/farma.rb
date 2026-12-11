class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.17.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.17.0/farma-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8711ed21c775ba6cdaf290c729bf623d52c531e7f0f44c29eee6f113f7c18f6"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.17.0/farma-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "c1a2298a6b81f5919f59c1b4e17a2cd35f35a8ea9f66bec140e1fdb346bb88b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.17.0/farma-0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "934800c516ec1b74408bed2caf77cfc2abfadd45a2327cde635100bd563ad443"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.17.0/farma-0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f3ea7bcacc518582af09797791d12c69fbdb978d734a39415fef3d4b5b069df"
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
