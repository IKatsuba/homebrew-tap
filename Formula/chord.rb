class Chord < Formula
  desc "Full-screen terminal client for ACP coding agents"
  homepage "https://github.com/IKatsuba/chord"
  version "0.80.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/IKatsuba/chord/releases/download/v0.80.0/chord-darwin-arm64.tar.gz"
      sha256 "96dec2deb1130c05b0bc70e051807489375731714ecfb3d8060c3177c43943f5"
    end
    on_intel do
      url "https://github.com/IKatsuba/chord/releases/download/v0.80.0/chord-darwin-x64.tar.gz"
      sha256 "eccdd11a2c9f825ec7ee592e9e84e915ae486236f0971d9adc13848ed56bdec2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IKatsuba/chord/releases/download/v0.80.0/chord-linux-arm64.tar.gz"
      sha256 "3dd9ee63a6d0a5e09c3aedba75eaf0a2910a1ac1f927a4284dbcd5b53c1c6f9f"
    end
    on_intel do
      url "https://github.com/IKatsuba/chord/releases/download/v0.80.0/chord-linux-x64.tar.gz"
      sha256 "d1eb0b26647ac88d942b9cd42404eb3cc05b2e5378e26c657e995f8417984b90"
    end
  end

  def install
    bin.install "chord"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chord --version")
  end
end
