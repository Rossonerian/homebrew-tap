class OfficeMode < Formula
  desc "Pixel-art terminal office for your AI coding agents"
  homepage "https://github.com/Rossonerian/agent-office"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d28144665e1dd4141f0ae4163ab88d8536c23ca075068a9211712258f1c69a03"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1f21b4915c38ea8e0945eb63026dbc5f847f5f803d28d2b94ce255412198b638"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3e56939a7a279a78e562a420c64cee10dd482aaebca76928672b160e65cbad0"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a70e92a63fe77fb1e9c1fe454dc9effe9c5468a924e75d3e2aeeeb2ee5dcb408"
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
