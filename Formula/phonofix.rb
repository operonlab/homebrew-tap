class Phonofix < Formula
  desc "Fix misheard names in transcripts by comparing how they sound"
  homepage "https://github.com/operonlab/phonofix"
  version "0.1.0"
  license all_of: ["MIT", "BSD-2-Clause", "Apache-2.0", "NAIST-2003"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.1.0/phonofix-0.1.0-darwin-arm64.tar.gz"
      sha256 "aa75251b2077f2f7e4bf415825aee808783e5e4360369df8c4d9fadc080805e5"
    else
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.1.0/phonofix-0.1.0-darwin-amd64.tar.gz"
      sha256 "86a0e0457615f7bf64355f72153f17f304266ea3204511fd62828fdf470a1665"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.1.0/phonofix-0.1.0-linux-arm64.tar.gz"
      sha256 "1419789a4e791db43a569769b44759a87b9b4023219c4517870632b71124be49"
    else
      url "https://github.com/operonlab/phonofix/releases/download/cli-v0.1.0/phonofix-0.1.0-linux-amd64.tar.gz"
      sha256 "3f7f5031a9a6ec4dd8a643962bb2626e947f0070135ce37db38d4d3bfe519b7b"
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
