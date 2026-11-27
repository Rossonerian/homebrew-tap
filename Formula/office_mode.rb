class OfficeMode < Formula
  desc "Pixel-art terminal office for your AI coding agents"
  homepage "https://github.com/Rossonerian/office_mode"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Rossonerian/office_mode/releases/download/v#{version}/office_mode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2a8ea57abc1de3074cc2cf17fd6ebab0f23f01bafba3a7961acbac90acfa5251"
    end

    on_intel do
      url "https://github.com/Rossonerian/office_mode/releases/download/v#{version}/office_mode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "db3385b7d4f98ce5bce38f29423b541971313e66f4dfd60cfd6ab5193ed5990d"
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
      office_mode installs `office`, `office_mode`, `office-hook`, and `office-desktop`.
      To wire Claude Code and Antigravity hooks automatically, run:
        office install-hooks
        office doctor
    EOS
  end

  test do
    assert_match "office #{version}", shell_output("#{bin}/office --version")
    assert_match "office #{version}", shell_output("#{bin}/office_mode --version")
    assert_match "themes", shell_output("#{bin}/office doctor")
  end
end
