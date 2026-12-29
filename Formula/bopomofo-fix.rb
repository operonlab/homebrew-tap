class BopomofoFix < Formula
  desc "Recover accidental Daqian Bopomofo typing while keeping original input intact"
  homepage "https://github.com/operonlab/bopomofo-fix"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.2.0/bopomofo-fix-0.2.0-darwin-arm64.tar.gz"
      sha256 "2acd0a61990d528d320df7a6b2fdc2e53130669b8a386df2c88b081b1b5f8122"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.2.0/bopomofo-fix-0.2.0-darwin-amd64.tar.gz"
      sha256 "84ed466f1982b4bc29c4385d27a72ddb2962217ce2b10f767b32542db9151c8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.2.0/bopomofo-fix-0.2.0-linux-arm64.tar.gz"
      sha256 "395326667dbba2975502bfe2d26f2ebc397fe22b4bc8c378a330f788b3c47cfb"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.2.0/bopomofo-fix-0.2.0-linux-amd64.tar.gz"
      sha256 "6d42b932eeaffa29f0d94f219b307dc7ba1ca3463fb8fdb69f56254255465a88"
    end
  end

  def install
    bin.install "bopomofo-fix"
  end

  def caveats
    <<~EOS
      To use with Claude Code, add this hook to ~/.claude/settings.json under hooks.UserPromptSubmit:
        bopomofo-fix --hook

      Add --pinyin to also emit numbered Hanyu Pinyin alongside Zhuyin:
        bopomofo-fix --hook --pinyin

      For other CLIs, pipe text to `bopomofo-fix --json` and attach the Zhuyin hints in your hook adapter.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bopomofo-fix --version")
    assert_match "ㄋㄧˇㄏㄠˇ", pipe_output("#{bin}/bopomofo-fix", "su3cl3\n")
    assert_match "ni3 hao3", pipe_output("#{bin}/bopomofo-fix --pinyin", "su3cl3\n")
    payload = '{"prompt":"幫我修一下 ji3ul4 謝謝"}'
    assert_match "ㄨㄛˇㄧㄠˋ", pipe_output("#{bin}/bopomofo-fix --hook", payload)
  end
end
