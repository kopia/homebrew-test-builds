# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261229.0.164804"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.164804/kopia-20261229.0.164804-macOS-x64.tar.gz"
    sha256 "63904911f2e52e49da751dedaf9e1d9ff14748dbb345dcaf61260a5389872f4d"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.164804/kopia-20261229.0.164804-macOS-arm64.tar.gz"
    sha256 "216365adacb0fd0009627eccf13971b363c85a7da793b6cba5f994da114a6e20"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.164804/kopia-20261229.0.164804-linux-x64.tar.gz"
    sha256 "89cb7c1bde61edaa4c67c3c3dfce345100a35b357ec13a680e5f99a5e0287375"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.164804/kopia-20261229.0.164804-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.164804/kopia-20261229.0.164804-linux-arm64.tar.gz"
    sha256 "f94ac299326184183753bb2ac7657bb74483ae8677cfa90c5b1cd0744970f418"
  end

  def install
    bin.install "kopia"
  end
end
