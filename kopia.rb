# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261229.0.155759"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.155759/kopia-20261229.0.155759-macOS-x64.tar.gz"
    sha256 "421a51af65ea380fc782bf6a4d41067d8c1363180c77e45603910f7e7c44d3d4"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.155759/kopia-20261229.0.155759-macOS-arm64.tar.gz"
    sha256 "6b07e840f463aa0997e5d0faffceca88d6ff93ed5303fde86c1f2faefe9aa221"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.155759/kopia-20261229.0.155759-linux-x64.tar.gz"
    sha256 "3cdf5a8c74636ebd410fc2e17d30b6d75f24a9a889b624f428aea0157d92ba27"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.155759/kopia-20261229.0.155759-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.155759/kopia-20261229.0.155759-linux-arm64.tar.gz"
    sha256 "5a0dd97eaba4983d0e786824e70354b5ead0ec12db772c75ad63f4b3b93d4159"
  end

  def install
    bin.install "kopia"
  end
end
