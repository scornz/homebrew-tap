class Dojo < Formula
  desc "Terminal dashboard for Claude Code and Codex accounts across your machines"
  homepage "https://github.com/scornz/dojo"
  license "MIT"

  # .github/workflows/update.yml keeps the version and checksums on the latest stable release.
  on_macos do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.3.0/dojo-darwin-arm64"
      sha256 "5947f9e784eb4b6d565e1d9f7b9b146aedd0cb937127af4144080edbe6a6a011"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.3.0/dojo-darwin-x64"
      sha256 "50a637d33f0768aeb62e6206456d843017ab643ae212c23bd0b39cc6ef3bc775"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.3.0/dojo-linux-arm64"
      sha256 "ddf82db91fff38a72dd92c08eb43425d8da7d9076a53850175d5a16832e91720"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.3.0/dojo-linux-x64"
      sha256 "41024f745fbcc6d815217e362f9e2ae33fcf813f285aa74f5e7a2b7929a0212f"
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
