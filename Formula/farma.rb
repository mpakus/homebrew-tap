class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.13.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.13.0/farma-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "68c2fc1c1930d2fb9fa714dcc922c366681de2f1a85cbda643c60e95f11b77bb"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.13.0/farma-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "648972d6f2b580a5261241834a271853f639e38f7431b65a5c7b25f9963092eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.13.0/farma-0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "725a101ba7ee868b62388468e164abcc865ce5214f295ac172b23701a8cfdcdb"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.13.0/farma-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "edf071698ba768e78c9c40bfc920ea71e49b649d950cdf812a5b0706fad35cef"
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
