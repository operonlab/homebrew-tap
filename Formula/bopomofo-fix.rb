class BopomofoFix < Formula
  desc "Recover accidental Daqian Bopomofo typing while keeping original input intact"
  homepage "https://github.com/operonlab/bopomofo-fix"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.2/bopomofo-fix-0.3.2-darwin-arm64.tar.gz"
      sha256 "8b3ae335cac0b48a75f346cca2e315b0aff0fe10a341ff24318ebed67ae8992a"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.2/bopomofo-fix-0.3.2-darwin-amd64.tar.gz"
      sha256 "0bb8775270628a0a5f9cfb54775398abc0af9773c012ee26e16194e06736d01a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.2/bopomofo-fix-0.3.2-linux-arm64.tar.gz"
      sha256 "96efa4c60e2ee6448a85985b22cbc9388d898a627eb1e7bba28306093fb7a020"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.2/bopomofo-fix-0.3.2-linux-amd64.tar.gz"
      sha256 "61aa8cfa6762ffc585427162b8e7c28caa7a610e1627697376e3a4528a0095ad"
    end
  end

  def install
    bin.install "bopomofo-fix"
  end

  def caveats
    <<~EOS
      Configure hooks interactively for your installed AI CLIs:
        bopomofo-fix init

      Or target a specific CLI (claude, codex, qwen, copilot, grok, agy, opencode, hermes, kimi):
        bopomofo-fix init --cli claude
        bopomofo-fix init --cli claude --pinyin
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bopomofo-fix --version")
    assert_match "ㄋㄧˇ ㄏㄠˇ", pipe_output("#{bin}/bopomofo-fix", "su3cl3\n")
    assert_match "ni3 hao3", pipe_output("#{bin}/bopomofo-fix --pinyin", "su3cl3\n")
    assert_match "zhan4", pipe_output("#{bin}/bopomofo-fix --pinyin", "w961o3tk 504\n")
    assert_match "Claude Code", shell_output("#{bin}/bopomofo-fix init --list")
    payload = '{"prompt":"幫我修一下 ji3ul4 謝謝"}'
    assert_match "ㄨㄛˇ ㄧㄠˋ", pipe_output("#{bin}/bopomofo-fix --hook", payload)
  end
end
