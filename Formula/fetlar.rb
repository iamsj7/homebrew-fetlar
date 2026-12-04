class Fetlar < Formula
  desc "Read, write, compare and search Word, Excel and PowerPoint files"
  homepage "https://fetlar.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://fetlar.dev/dl/0.7.2/fetlar-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "51f6cab65816ab020693b5a9e172343b091144c01246dfe67722a27093c358ac"
    end
    on_intel do
      url "https://fetlar.dev/dl/0.7.2/fetlar-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "e2e9d9416c70cd5b36876c9101a15c5dc2b7e42d1243c7cb1a5b0367fdc840b3"
    end
  end

  on_linux do
    on_arm do
      url "https://fetlar.dev/dl/0.7.2/fetlar-v0.7.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b82f6893c00aefb53cc75d2489bce80f86183933def9fd7beeaa36829a7b966f"
    end
    on_intel do
      url "https://fetlar.dev/dl/0.7.2/fetlar-v0.7.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dca20806dc71a3b4903dc9253ff2ab68d76e7846115bdce083593e3010661522"
    end
  end

  def install
    bin.install "fetlar"
    doc.install "README.md"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt"
  end

  def caveats
    <<~EOS
      Updates come through Homebrew: run `brew upgrade fetlar`.
      To connect Claude Code:  claude mcp add --scope user fetlar -- fetlar mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fetlar --version")
    (testpath/"t.csv").write("name,amount\nMuscat,1250\n")
    assert_match "Muscat", shell_output("#{bin}/fetlar #{testpath}/t.csv")
  end
end
