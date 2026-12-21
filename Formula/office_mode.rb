class OfficeMode < Formula
  desc "Pixel-art terminal office for your AI coding agents"
  homepage "https://github.com/Rossonerian/agent-office"
  version "2.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8b4c24abe0334c7ad66f7ba81833e7d1c3257ddb1208fbd5c303ce64f2e7abf2"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "24b285facd89bf3208ed31176e6d220a4a240f4cb8f1513bd091b7cdd8f51162"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6bb108aa5d06533519277dbba5cab0df2d15137980500c4c4bba1d9d36f7a53"
    end

    on_intel do
      url "https://github.com/Rossonerian/agent-office/releases/download/v#{version}/office_mode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "969627ea7c6e843f43612409bef370b3555df233e42d005b9f45b1b70b94bea0"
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
