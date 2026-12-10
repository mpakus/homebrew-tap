class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.6.0/farma-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "da6db3bb663318379cd7f4afe0ec6cd25df97775753048906cba6496aad99b89"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.6.0/farma-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "c2bfca3296d39ff5497aa74f44bb9dac5eca829a36e21b68e8935cf10bea8762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.6.0/farma-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08d2cf1ba2db85c83d7c2cea66e0fbd42e76ef82648ff0c7a7d81e26fa1f28fb"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.6.0/farma-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf295c6cb93fc80ef46ce290adee9711938094569f9185da15d0cf25bc22901d"
    end
  end

  def install
    bin.install "bin/farma"
    pkgshare.install "README.md", "CHANGELOG.md", "THIRD_PARTY.md", "build.json", "config", "docs", "licenses"
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
  end

  test do
    assert_equal "farma #{version}", shell_output("#{bin}/farma --version").strip
  end
end
