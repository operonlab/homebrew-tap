class BopomofoFix < Formula
  desc "Recover accidental Daqian Bopomofo typing while keeping original input intact"
  homepage "https://github.com/operonlab/bopomofo-fix"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.0/bopomofo-fix-0.3.0-darwin-arm64.tar.gz"
      sha256 "5816b67cebbb3f95a407d07d8c465e00abc6cbc1593ad12af7b9ebe6c728c7be"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.0/bopomofo-fix-0.3.0-darwin-amd64.tar.gz"
      sha256 "dd499a6d076d851376d273f65eafebb481dfce02e97d4a2f50cb010e043d82dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.0/bopomofo-fix-0.3.0-linux-arm64.tar.gz"
      sha256 "eed2048d6a5ea724b3e2720596275a5f14b2eed9147b0914a8a0eccdf951f546"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.0/bopomofo-fix-0.3.0-linux-amd64.tar.gz"
      sha256 "3f99116ffc8563cfed6a9d352d99db99535d549f486e45b9397667ef2b87059a"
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
    assert_match "ㄋㄧˇㄏㄠˇ", pipe_output("#{bin}/bopomofo-fix", "su3cl3\n")
    assert_match "ni3 hao3", pipe_output("#{bin}/bopomofo-fix --pinyin", "su3cl3\n")
    assert_match "Claude Code", shell_output("#{bin}/bopomofo-fix init --list")
    payload = '{"prompt":"幫我修一下 ji3ul4 謝謝"}'
    assert_match "ㄨㄛˇㄧㄠˋ", pipe_output("#{bin}/bopomofo-fix --hook", payload)
  end
end
