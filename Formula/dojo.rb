class Dojo < Formula
  desc "Terminal dashboard for Claude Code and Codex accounts across your machines"
  homepage "https://github.com/scornz/dojo"
  version "0.1.0"
  license "MIT"

  # .github/workflows/update.yml keeps the version and checksums on the latest stable release.
  on_macos do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v#{version}/dojo-darwin-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v#{version}/dojo-darwin-x64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v#{version}/dojo-linux-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v#{version}/dojo-linux-x64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
