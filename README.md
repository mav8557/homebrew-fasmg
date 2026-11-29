# homebrew-fasmg

A Homebrew tap that packages [fasmg](https://flatassembler.net/) (flat assembler g, "l8vn" release) for macOS.

fasmg is the successor to fasm 1. Upstream ships macOS builds of fasmg, but **not** of fasm 1.x (fasm 1 is available for Linux, Windows, DOS and Unix/libc only), so this tap packages fasmg.

## Install

```sh
brew tap <your-github-user>/fasmg
brew install fasmg
```

Replace `<your-github-user>` with the GitHub account that hosts this repository. Homebrew expects the repo to be named `homebrew-fasmg`, which lets `brew tap <user>/fasmg` resolve it.

## Notes

- The binary is the upstream x86_64 Mach-O build. On Apple Silicon it runs under Rosetta 2. If prompted, install it with `softwareupdate --install-rosetta`.
- The wrapper sets `INCLUDE` to the bundled `examples/x86/include`, so `include '8086.inc'`-style lookups work.
- The upstream download URL is not versioned. When upstream publishes a new release, update `url`, `version` and `sha256` in `Formula/fasmg.rb`.
