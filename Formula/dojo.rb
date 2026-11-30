class Dojo < Formula
  desc "Terminal dashboard for Claude Code and Codex accounts across your machines"
  homepage "https://github.com/scornz/dojo"
  license "MIT"

  # .github/workflows/update.yml keeps the version and checksums on the latest stable release.
  on_macos do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.2.1/dojo-darwin-arm64"
      sha256 "d8fc5f3949f701147f0069a92cce1e08c7ea1a8ccb7a3292ed41b7a34fcac2f9"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.2.1/dojo-darwin-x64"
      sha256 "99d867fdea09fe69592e8335bf932b8e3b3f15ebe444d7cdbd69ffdf53e71810"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.2.1/dojo-linux-arm64"
      sha256 "6740c4d66be68f614590e4a944eeee4dc4cf1e6853d041d79bb0df8f512e4b2e"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.2.1/dojo-linux-x64"
      sha256 "cfa75d2cf009fbb0cc0674ceb63657a07b25cf659287fa9b00ff35dd0f1b7f0a"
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
