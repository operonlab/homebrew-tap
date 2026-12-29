class BopomofoFix < Formula
  desc "Recover accidental Daqian Bopomofo typing while keeping original input intact"
  homepage "https://github.com/operonlab/bopomofo-fix"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.1.0/bopomofo-fix-0.1.0-darwin-arm64.tar.gz"
      sha256 "fb1748b7ff8d007402307fd35b04e9a951c419e977aa610a670e57274aaf6ea6"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.1.0/bopomofo-fix-0.1.0-darwin-amd64.tar.gz"
      sha256 "83f2e731628930fab7e1ac151eae8ecd9d3da39744e4106a84680508f59a42c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.1.0/bopomofo-fix-0.1.0-linux-arm64.tar.gz"
      sha256 "4e80961c40ab182f62f02d7d0c26c4cc27cb92c27c4af2347eb3c754f9785323"
    else
      url "https://github.com/operonlab/bopomofo-fix/releases/download/v0.1.0/bopomofo-fix-0.1.0-linux-amd64.tar.gz"
      sha256 "8d5fe38cd304b88510b5ca16f57a8b0779001f9dbcd87f15a3adb61575b5c5ee"
    end
  end

  def install
    bin.install "bopomofo-fix"
  end

  def caveats
    <<~EOS
      To use with Claude Code, add this hook to ~/.claude/settings.json under hooks.UserPromptSubmit:
        bopomofo-fix --hook

      For other CLIs, pipe text to `bopomofo-fix --json` and attach the Zhuyin hints in your hook adapter.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bopomofo-fix --version")
    assert_match "ㄋㄧˇㄏㄠˇ", pipe_output("#{bin}/bopomofo-fix", "su3cl3\n")
    payload = '{"prompt":"幫我修一下 ji3ul4 謝謝"}'
    assert_match "ㄨㄛˇㄧㄠˋ", pipe_output("#{bin}/bopomofo-fix --hook", payload)
  end
end
