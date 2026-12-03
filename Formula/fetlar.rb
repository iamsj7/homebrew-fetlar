class Fetlar < Formula
  desc "Read, write, compare and search Word, Excel and PowerPoint files"
  homepage "https://fetlar.dev"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://fetlar.dev/dl/0.6.0/fetlar-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "3de31292f8dd9502825fa2403597472ccf93418a7b64259b29df06acb64f8899"
    end
    on_intel do
      url "https://fetlar.dev/dl/0.6.0/fetlar-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9be1078135e4e02ea6b7ed8c9faf1cf5cafc81a07c3572b650cf2a18081f26ac"
    end
  end

  on_linux do
    on_arm do
      url "https://fetlar.dev/dl/0.6.0/fetlar-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57567d654b034a78e7071f48b453e03c5055668537b37361c01c011b6c7ad2cf"
    end
    on_intel do
      url "https://fetlar.dev/dl/0.6.0/fetlar-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5260d47bdfc4879d73ae67aed70cd27e343a612ffcb4448374e37982c5c88ca0"
    end
  end

  livecheck do
    url "https://fetlar.dev/dl/latest.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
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
