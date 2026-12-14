class Chord < Formula
  desc "Full-screen terminal client for ACP coding agents"
  homepage "https://github.com/IKatsuba/chord"
  version "0.74.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IKatsuba/chord/releases/download/v0.74.0/chord-darwin-arm64.tar.gz"
      sha256 "89dea66e6048ef2f065c09bf1f2bb576def9e0854800c4079ca1f3d843bea752"
    end
    on_intel do
      url "https://github.com/IKatsuba/chord/releases/download/v0.74.0/chord-darwin-x64.tar.gz"
      sha256 "32f4c50db39357fe6af2d4d0ce98ead655d8e9b51f496e8148f4d7b63a3cee79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IKatsuba/chord/releases/download/v0.74.0/chord-linux-arm64.tar.gz"
      sha256 "6d2c921a82e3410eb91b71894a62f262cd916cf38d6a7e851ebf9c7395701797"
    end
    on_intel do
      url "https://github.com/IKatsuba/chord/releases/download/v0.74.0/chord-linux-x64.tar.gz"
      sha256 "65c84fca50ae6e47d96934d427a971eacf922994463b397e50e92ef734b1f2fa"
    end
  end

  def install
    libexec.install "chord"
    (bin/"chord").write <<~SH
      #!/bin/sh
      if [ "${DART_VM_OPTIONS+set}" = set ]; then
        CHORD_LAUNCHER_DART_VM_OPTIONS="set:$DART_VM_OPTIONS"
      else
        CHORD_LAUNCHER_DART_VM_OPTIONS=unset
      fi
      DART_VM_OPTIONS="--new_gen_semi_max_size=16,--idle_timeout_micros=1000000"
      export CHORD_LAUNCHER_DART_VM_OPTIONS DART_VM_OPTIONS
      exec "#{libexec}/chord" "$@"
    SH
    chmod 0755, bin/"chord"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chord --version")
  end
end
