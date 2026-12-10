class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.4.0/farma-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "6551d402d6b8882be451bd0eed5c7ae1c51e18bab9ffdd7e1faf5eddf5738fdf"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.4.0/farma-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "dad1c3863015a6720750efe3b0f6f5fe9e654601797d99ccd604a91670a54e19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.4.0/farma-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d036e68d7c979630d2b4ad165c8bf44070ea117ea58d1faa70f3df3a99ac83c"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.4.0/farma-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37a97caa65470371c78006554a4bcdaa9ddcb44e7ac44d17bd1420e4f45fb843"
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
