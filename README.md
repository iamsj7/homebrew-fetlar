# Homebrew tap for Fetlar

[Fetlar](https://fetlar.dev) reads, writes, compares and searches Word, Excel and PowerPoint files the way
their authors see them. Free and open source (Apache-2.0), for macOS and Linux on Apple Silicon, Intel, x64 and Arm.

```sh
brew install iamsj7/fetlar/fetlar
```

Update with `brew upgrade fetlar`. Connect Claude Code with `claude mcp add --scope user fetlar -- fetlar mcp`.

The formula installs the release archives from https://fetlar.dev/dl/. Their checksums come from each release's
signed `SHA256SUMS`: `./update.sh <version>` verifies that signature against Fetlar's release key
(`RWRxNSKFydwfQgglI2+/8tk7KUu9AAOHy8ZKHOtiqZEuTW90hL4R1blO`) before it writes the formula.

Source code and issues: https://github.com/iamsj7/fetlar
