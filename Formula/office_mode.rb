class OfficeMode < Formula
  desc "Pixel-art terminal office for your AI coding agents"
  homepage "https://github.com/Rossonerian/agent-office"
  version "2.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8e2e1e2c4f68123852185e77242d454aa29914cbb6b855bce2759f43a1ccfab7"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ac7f70ef470a97c608da5afef3fe12f4b0a96dce2ffab407a964ef226f1fcbf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fcc6f5b04713ccce2bd49f6719e35d9426b211495b7d2589bd7397d111c68623"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b8e8251e87f80aa8bd22411a9ed43ad84b72efeb477de6f927558ce6c512608"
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
