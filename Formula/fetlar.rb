class Fetlar < Formula
  desc "Read, write, compare and search Word, Excel and PowerPoint files"
  homepage "https://fetlar.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://fetlar.dev/dl/0.7.1/fetlar-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "a686d6f2672ee3314bc862380ba55dbb373e60def399b8ebbfc508f91fe5b2d4"
    end
    on_intel do
      url "https://fetlar.dev/dl/0.7.1/fetlar-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "71974a724b80312f08f7b8c045b634f0b3e225accb5d0c2f000eec3ed8d9d332"
    end
  end

  on_linux do
    on_arm do
      url "https://fetlar.dev/dl/0.7.1/fetlar-v0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3bb28f3f51b877e0894672ed23a8c897ec24901779aa2e94b7fdff2fcd225602"
    end
    on_intel do
      url "https://fetlar.dev/dl/0.7.1/fetlar-v0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fed6330b888dcc85516cca72f3941fef5e567be2d7b2252b2d7d456b463bd0ed"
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
