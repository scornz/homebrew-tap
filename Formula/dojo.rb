class Dojo < Formula
  desc "Terminal dashboard for Claude Code and Codex accounts across your machines"
  homepage "https://github.com/scornz/dojo"
  license "MIT"

  # .github/workflows/update.yml keeps the version and checksums on the latest stable release.
  on_macos do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.2.0/dojo-darwin-arm64"
      sha256 "926da0db66e840c2cacb49aebe8929b9042a5dc4c98d7f9d84592912cfdee965"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.2.0/dojo-darwin-x64"
      sha256 "6a9daf53285c8d1a75298e7fec3daa10cb129fc0a3bb458268cb1d447dfa2605"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scornz/dojo/releases/download/v0.2.0/dojo-linux-arm64"
      sha256 "d868b93fa11d4778d5c6cae0ad2f5a93dbbeec078698ddd1d3ecb92b264ef277"
    end
    on_intel do
      url "https://github.com/scornz/dojo/releases/download/v0.2.0/dojo-linux-x64"
      sha256 "94e6bb53e4eae5597ef0360ef426cd02f93e17701cc241afdd46f61f33d62dc4"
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
