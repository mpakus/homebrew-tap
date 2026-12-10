class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.2.1/farma-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "6d2358d84a296807e592cf755bf701447fb33f08561d63dcdfcb76d28c4338b7"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.2.1/farma-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "6d6a2e13fa025e87d1d55d0ff2194e4dea614aa55ce42d1b818b590cb933742c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.2.1/farma-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9e715d73cc30703c402c3e963e6d4acabbd2d0fd6ba50f774c9982c0005786a"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.2.1/farma-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84461712b24323d2c11940f701bd28dc368a07bd6eee78ac3bbff983d8cbedec"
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
