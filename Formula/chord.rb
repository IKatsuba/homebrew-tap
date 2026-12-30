class Chord < Formula
  desc "Full-screen terminal client for ACP coding agents"
  homepage "https://github.com/IKatsuba/chord"
  version "0.79.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/IKatsuba/chord/releases/download/v0.79.0/chord-darwin-arm64.tar.gz"
      sha256 "4947c7db7c9f0166df5d0fd20ac40d71bff0a35c5385dc0d6beee21869325ef4"
    end
    on_intel do
      url "https://github.com/IKatsuba/chord/releases/download/v0.79.0/chord-darwin-x64.tar.gz"
      sha256 "787d2f2ab92ce73fdc47efe082871c305535c81885a98162a59109014d3e67da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IKatsuba/chord/releases/download/v0.79.0/chord-linux-arm64.tar.gz"
      sha256 "e97df0dd70e05378480079c15bbeacea0e6c915b4c1ef162a3ec6aa6d8a3a76a"
    end
    on_intel do
      url "https://github.com/IKatsuba/chord/releases/download/v0.79.0/chord-linux-x64.tar.gz"
      sha256 "ac1124b8f0e272a56bdb167d186476863f344dd26be55aa41f07082c906c4fc1"
    end
  end

  def install
    bin.install "chord"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chord --version")
  end
end
