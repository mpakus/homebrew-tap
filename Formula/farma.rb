class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.3.0/farma-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "1222d65f4cf2d3cd03d3b43558cd4dbab61486f394bc806e16def88ebbe2aa01"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.3.0/farma-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "39943c7f8f1adb5ed7835bc01eff8cea3600cf6c45a82f201bebe292e556ac22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.3.0/farma-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b10f4259e5a1afee591cad403c242315153fbcf8ed61aeb05e0ccbadad107cd4"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.3.0/farma-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c65b99c2477c07e14ae9ef66b5b9c59c7e91a12f819d2433baa888f3d02d6a34"
    end
  end

  def install
    bin.install "bin/farma"
    pkgshare.install "README.md", "CHANGELOG.md", "THIRD_PARTY.md", "build.json", "config", "docs", "licenses"
  end

  test do
    assert_equal "farma #{version}", shell_output("#{bin}/farma --version").strip
  end
end
