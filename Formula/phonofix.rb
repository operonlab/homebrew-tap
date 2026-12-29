class Phonofix < Formula
  desc "Fix misheard names in transcripts by comparing how they sound"
  homepage "https://github.com/operonlab/phonofix"
  version "0.2.1"
  license all_of: ["MIT", "BSD-2-Clause", "Apache-2.0", "NAIST-2003"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.1/phonofix-0.2.1-darwin-arm64.tar.gz"
      sha256 "0139b499d0180412abfdf66fd78b57b75830efff4d5c7f1c287384b35c1bbbce"
    else
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.1/phonofix-0.2.1-darwin-amd64.tar.gz"
      sha256 "55102f1ff7269cf3a7746b7ad48195db41a1def3a0ef696cfa777a38ceeba913"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.1/phonofix-0.2.1-linux-arm64.tar.gz"
      sha256 "543193e56000857941bf2dfbef4260d35dcb7983b79fc2ab6641b19fc3ee712e"
    else
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.1/phonofix-0.2.1-linux-amd64.tar.gz"
      sha256 "8a369994c3b7b284511c7c5a2acd7b4668556c7450a15024334f87e6b376870f"
    end
  end

  def install
    bin.install "phonofix"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phonofix --version")
    assert_equal "我在台北車站用 Sonnet",
                 shell_output("#{bin}/phonofix correct --term 台北車站 --term Sonnet '我在胎北車站用 Sonic'").strip
    (testpath/"terms.json").write('{"米津玄師": {"reading": ["よねづけんし"]}, "강남역": []}')
    assert_equal "米津玄師の新曲",
                 shell_output("#{bin}/phonofix correct --terms terms.json '米津県市の新曲'").strip
    assert_equal "강남역에서 만나요",
                 shell_output("#{bin}/phonofix correct --terms terms.json '강남녁에서 만나요'").strip
  end
end
