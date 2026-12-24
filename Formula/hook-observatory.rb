class HookObservatory < Formula
  desc "Hook executor that guards what coding agents run"
  homepage "https://github.com/operonlab/hook-observatory"
  version "0.3.0"
  license "MIT"

  depends_on "jq" # install.sh merges ~/.claude/settings.json with it

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.0/hook-observatory-0.3.0-darwin-arm64.tar.gz"
      sha256 "1e639877982c6cb5c7a42ac5eb6a0dde5e1301b8ad28416f713abbe298c09fee"
    else
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.0/hook-observatory-0.3.0-darwin-amd64.tar.gz"
      sha256 "0caf354abc674878449f6b6ea766e86077fca90324fb34e2262a75b1436d30a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.0/hook-observatory-0.3.0-linux-arm64.tar.gz"
      sha256 "8e43e531b1118a41f96277f46e4b5aff583c4835455e1ffefd923636a374220b"
    else
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.0/hook-observatory-0.3.0-linux-amd64.tar.gz"
      sha256 "79fbe09007ce95975cfbf282412d2bf915b8b727623dd31a00b8bfce5ad54493"
    end
  end

  def install
    bin.install "hook-observatory"
    libexec.install "install.sh", "config.example.yaml"
    (bin/"hook-observatory-setup").write <<~SH
      #!/bin/bash
      exec "#{opt_libexec}/install.sh" --binary "#{opt_bin}/hook-observatory" "$@"
    SH
  end

  def caveats
    <<~EOS
      Register the hooks in ~/.claude/settings.json, and run it again after each upgrade:
        hook-observatory-setup

      Your settings: ~/.hook-observatory/config.yaml
      Remove the hooks before uninstalling:
        hook-observatory-setup --uninstall

      Upgrading from 0.2.1: the MCP server (`hook-observatory serve`) is gone.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hook-observatory --version")
    payload = '{"tool_name":"Bash","tool_input":{"command":"rm -rf ~/"}}'
    assert_match '"decision":"block"', pipe_output("#{bin}/hook-observatory PreToolUse", payload)
    system bin/"hook-observatory-setup"
    assert_path_exists testpath/".hook-observatory/config.yaml"
    assert_match "PreToolUse", (testpath/".claude/settings.json").read
  end
end
