#!/usr/bin/env bash
# Point Formula/fetlar.rb at a release on fetlar.dev: ./update.sh 0.6.1
# Checksums come from the release's SHA256SUMS, verified against Fetlar's release key first.
set -euo pipefail
cd "$(dirname "$0")"
V="${1:?usage: ./update.sh <version>}"
[[ "$V" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "bad version: $V" >&2; exit 1; }
PUBKEY="RWRxNSKFydwfQgglI2+/8tk7KUu9AAOHy8ZKHOtiqZEuTW90hL4R1blO"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
curl -fsS "https://fetlar.dev/dl/$V/SHA256SUMS" -o "$T/SHA256SUMS"
curl -fsS "https://fetlar.dev/dl/$V/SHA256SUMS.sig" -o "$T/SHA256SUMS.sig"
minisign -Vm "$T/SHA256SUMS" -x "$T/SHA256SUMS.sig" -P "$PUBKEY" >/dev/null
grep -q "^trusted comment: fetlar $V$" "$T/SHA256SUMS.sig" || { echo "signature is not for fetlar $V" >&2; exit 1; }
sum() { awk -v f="fetlar-v$V-$1.tar.gz" '$2 == f { print $1 }' "$T/SHA256SUMS"; }
for t in aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-musl x86_64-unknown-linux-musl; do
  [[ -n "$(sum $t)" ]] || { echo "no $t archive in $V" >&2; exit 1; }
done
cat > Formula/fetlar.rb <<RUBY
class Fetlar < Formula
  desc "Read, write, compare and search Word, Excel and PowerPoint files"
  homepage "https://fetlar.dev"
  version "$V"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://fetlar.dev/dl/$V/fetlar-v$V-aarch64-apple-darwin.tar.gz"
      sha256 "$(sum aarch64-apple-darwin)"
    end
    on_intel do
      url "https://fetlar.dev/dl/$V/fetlar-v$V-x86_64-apple-darwin.tar.gz"
      sha256 "$(sum x86_64-apple-darwin)"
    end
  end

  on_linux do
    on_arm do
      url "https://fetlar.dev/dl/$V/fetlar-v$V-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$(sum aarch64-unknown-linux-musl)"
    end
    on_intel do
      url "https://fetlar.dev/dl/$V/fetlar-v$V-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$(sum x86_64-unknown-linux-musl)"
    end
  end

  livecheck do
    url "https://fetlar.dev/dl/latest.txt"
    regex(/^v?(\\d+(?:\\.\\d+)+)\$/i)
  end

  def install
    bin.install "fetlar"
    doc.install "README.md"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt"
  end

  def caveats
    <<~EOS
      Updates come through Homebrew: run \`brew upgrade fetlar\`.
      To connect Claude Code:  claude mcp add --scope user fetlar -- fetlar mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fetlar --version")
    (testpath/"t.csv").write("name,amount\\nMuscat,1250\\n")
    assert_match "Muscat", shell_output("#{bin}/fetlar #{testpath}/t.csv")
  end
end
RUBY
echo "Formula/fetlar.rb now installs fetlar $V"
