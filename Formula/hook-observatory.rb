class HookObservatory < Formula
  desc "Hook executor that guards what coding agents run"
  homepage "https://github.com/operonlab/hook-observatory"
  version "0.3.1"
  license "MIT"

  depends_on "jq" # install.sh merges ~/.claude/settings.json with it

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.1/hook-observatory-0.3.1-darwin-arm64.tar.gz"
      sha256 "5c4ba2b1d343358390d3c5fb21a9b1a9b16a3463e538f554c002294259bcdbd0"
    else
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.1/hook-observatory-0.3.1-darwin-amd64.tar.gz"
      sha256 "ba6226756428b4a4cf9affff30abb117ea34be69a5a9a4f6d26e2de8300fbb36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.1/hook-observatory-0.3.1-linux-arm64.tar.gz"
      sha256 "81ba3ac075461d5baa03a6344ca2ddd2bfca2fe53c3304a775e4c6484a9f8398"
    else
      url "https://github.com/operonlab/hook-observatory/releases/download/v0.3.1/hook-observatory-0.3.1-linux-amd64.tar.gz"
      sha256 "d24960ec43077960a2c98eb98475957d0626178030745362b57285157c3b4e0e"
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
