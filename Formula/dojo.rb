class Dojo < Formula
  desc "Terminal dashboard for Claude Code and Codex accounts across your machines"
  homepage "https://github.com/scornz/dojo"
  license "MIT"

  # .github/workflows/update.yml keeps the version and checksums on the latest stable release.
  on_macos do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.2.2/dojo-darwin-arm64"
      sha256 "0d9411a813d0276044584556e681d86db0ce05c7b7a168a31ea111b3de305a3e"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.2.2/dojo-darwin-x64"
      sha256 "01b2bb6abcce5a9242cbd9c293cadbd7c428643b6ce724ce2d88653b3ddb7c9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.2.2/dojo-linux-arm64"
      sha256 "58f7b1800f6d93f4cd97161e15a8fc7e9ff87e9bcf3a82de7293ec9443609067"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.2.2/dojo-linux-x64"
      sha256 "e2a5a628677234ab0b949b0c23dad9e09f184175683371c82ea88e20412e6016"
    end
  end

  def install
    libexec.install Dir["dojo-*"].first => "dojo"
    chmod 0755, libexec/"dojo"
    # On first run this copy installs dojo in ~/.local/bin, then hands off to that self-updating copy.
    (bin/"dojo").write_env_script libexec/"dojo", DOJO_BOOTSTRAP: "1"
  end

  test do
    ENV["DOJO_NO_UPDATE"] = "1"
    assert_equal version.to_s, shell_output("#{bin}/dojo version").strip
  end
end
