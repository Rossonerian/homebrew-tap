class OfficeMode < Formula
  desc "Pixel-art terminal office for your AI coding agents"
  homepage "https://github.com/Rossonerian/agent-office"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d3dae98da1a8149490dcf0e9ce574281acb1b121141c6641c4413131fc849230"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "90a02425618e4cb1038e6e7aaa73c66760716ad167f9bd70f89714e8dcee066e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16d5873e1dc321e24b1afa5fc59b604d6f82c25d438fc1a6faae75db3d61f184"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49d51e56b48f483a0a0e6090f806579168530672ca3526963afb1f6b0f96d966"
    end
  end

  def install
    bin.install "office"
    bin.install "office-hook"
    bin.install "office-desktop" if File.exist?("office-desktop")
    bin.install_symlink "office" => "office_mode"
    (share/"office_mode").install "assets"
  end

  def caveats
    <<~EOS
      office_mode installs `office`, `office_mode`, `office-hook`, and `office-desktop` (`office desktop`).
      To wire Claude Code and Antigravity hooks automatically, run:
        office install-hooks
        office doctor
    EOS
  end

  test do
    assert_match "office #{version}", shell_output("#{bin}/office --version")
    assert_match "office #{version}", shell_output("#{bin}/office_mode --version")
    assert_match version.to_s, shell_output("#{bin}/office-desktop --version") if (bin/"office-desktop").exist?
    assert_match "themes", shell_output("#{bin}/office doctor")
  end
end
