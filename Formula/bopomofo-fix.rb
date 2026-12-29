class BopomofoFix < Formula
  desc "Recover accidental Daqian Bopomofo typing while keeping original input intact"
  homepage "https://github.com/operonlab/bopomofo-fix"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.1/bopomofo-fix-0.3.1-darwin-arm64.tar.gz"
      sha256 "fbe4a14f710cc9cc96be00c987f87ba77f3f40dd4e861d8cc87a8c893098828e"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.1/bopomofo-fix-0.3.1-darwin-amd64.tar.gz"
      sha256 "49248330c4d4f077a0b6e564b3d788fdeaf510ab2b6627003dfa549f636c10e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.1/bopomofo-fix-0.3.1-linux-arm64.tar.gz"
      sha256 "ca1fc8bb9fed5f4e7ab239d43dbda43b718c6315d191c6baf32d6be6f3a2e79a"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.3.1/bopomofo-fix-0.3.1-linux-amd64.tar.gz"
      sha256 "6c0fe8047e7b5aa110689c2af1efd8171bc129f4fcbe1d3bbdc6cf911786e9a1"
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
    assert_match "Claude Code", shell_output("#{bin}/bopomofo-fix init --list")
    payload = '{"prompt":"幫我修一下 ji3ul4 謝謝"}'
    assert_match "ㄨㄛˇ ㄧㄠˋ", pipe_output("#{bin}/bopomofo-fix --hook", payload)
  end
end
