class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.16.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.16.0/farma-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "30fbb56f9299da6c21c58d176c1533d2b88e438555c59d2a378438183982c71f"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.16.0/farma-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "d42a3575492a45db7a7eb391fefbca4c8f3e1c46d5562926fc67156d3a137585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.16.0/farma-0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5603f23131132b1fdbb7bb43a80cb1e18e87899c63e5e64fa5ea52e4feaed2f2"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.16.0/farma-0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "907c05546b452531ec65daabbcef5105991e0bd10e77c0e0f6615dfd0050c6fb"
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
