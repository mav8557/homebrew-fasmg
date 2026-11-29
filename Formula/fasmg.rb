class RosettaRequirement < Requirement
  fatal true

  satisfy(build_env: false) do
    !Hardware::CPU.arm? ||
      File.exist?("/Library/Apple/usr/libexec/oah/libRosettaRuntime")
  end

  def message
    <<~EOS
      fasmg is an x86_64 binary and needs Rosetta 2 on Apple Silicon.
      Install it with:
        softwareupdate --install-rosetta --agree-to-license
    EOS
  end
end

class Fasmg < Formula
  desc "Flat assembler g: programmable assembler, successor to fasm 1"
  homepage "https://flatassembler.net/"
  url "https://flatassembler.net/fasmg.l8vn.zip"
  version "l8vn"
  sha256 "943b81506942294505fc408f52fabdeedb96ff533397c400d663cab6fa10aefd"
  license "BSD-3-Clause"

  depends_on :macos
  depends_on RosettaRequirement

  def install
    # The x86_64 Mach-O build; on Apple Silicon it runs under Rosetta 2.
    libexec.install "source/macos/x64/fasmg"

    # fasmg finds x86 instruction sets and examples via the INCLUDE
    # environment variable, so wrap the binary to set it.
    pkgshare.install "examples", "docs", "readme.txt", "license.txt"
    (bin/"fasmg").write <<~SH
      #!/bin/sh
      INCLUDE="#{pkgshare}/examples/x86/include${INCLUDE:+;$INCLUDE}"
      export INCLUDE
      exec "#{libexec}/fasmg" "$@"
    SH
    chmod 0755, bin/"fasmg"
  end

  test do
    cp pkgshare/"examples/x86/hello.asm", testpath
    system bin/"fasmg", "hello.asm", "hello.com"
    assert_match "Hello world!", (testpath/"hello.com").binread
  end
end
