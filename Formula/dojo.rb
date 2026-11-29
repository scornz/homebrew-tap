class Dojo < Formula
  desc "Terminal dashboard for Claude Code and Codex accounts across your machines"
  homepage "https://github.com/scornz/dojo"
  license "MIT"

  # .github/workflows/update.yml keeps the version and checksums on the latest stable release.
  on_macos do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.1.0/dojo-darwin-arm64"
      sha256 "2ada197bbd86183d0a4e6d95a37cf88c333b6184d5b854b9cb0eff6fc50d98e7"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.1.0/dojo-darwin-x64"
      sha256 "0c6394ee5d66ede8773dc7f251995d0eb5061a9fd1793158d1493bc0d65b72d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.1.0/dojo-linux-arm64"
      sha256 "728d4594ad30c45ca2242dfa03f7108004ae08e933c73f4008732e892e51f0f9"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.1.0/dojo-linux-x64"
      sha256 "45d741f2c9eb7fcd83fa60cdeabc19c50724e1ac0cddad8827e710f355c544e1"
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
