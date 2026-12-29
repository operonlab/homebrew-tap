class Phonofix < Formula
  desc "Fix misheard names in transcripts by comparing how they sound"
  homepage "https://github.com/operonlab/phonofix"
  version "0.2.0"
  license all_of: ["MIT", "BSD-2-Clause", "Apache-2.0", "NAIST-2003"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.0/phonofix-0.2.0-darwin-arm64.tar.gz"
      sha256 "c8d6b61eb9eaf443b04f5ea46bbc37d2bd7bee18afb042f7876a52de3f246566"
    else
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.0/phonofix-0.2.0-darwin-amd64.tar.gz"
      sha256 "dc651ccfb3b439ea1be9e700499b543d29316078c8c2cdedd2540bb53c83d349"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.0/phonofix-0.2.0-linux-arm64.tar.gz"
      sha256 "d867147aba4ef1e0e5fcb5959dd19f2a2e703264b810e897ab247f0de982715d"
    else
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.2.0/phonofix-0.2.0-linux-amd64.tar.gz"
      sha256 "83dacb44419d35fa0d29d6a613c96c6224c38e806c717bc054829b56509e486b"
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
