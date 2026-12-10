class Farma < Formula
  desc "Two-panel terminal file manager with an editor, archives and file previews"
  homepage "https://github.com/mpakus/farma"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.5.0/farma-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a0b3882ef444852a32b97ed605d84685df39d99c694884217fb82ee07fb49c1a"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.5.0/farma-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "d020c60c852aa60fd07ad5de9c8be338607dd90f487796bf42b03c5eb726a3b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpakus/farma/releases/download/v0.5.0/farma-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a4f516152cafa2199f43dfac1bf0e435af0c62d9d14a3da45704636166bb4cf"
    end
    on_intel do
      url "https://github.com/mpakus/farma/releases/download/v0.5.0/farma-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d98c754ce8ac7c3e8e4a315ac307de9a2aa1dc3a3daba34f47a30d93b4a4288e"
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
