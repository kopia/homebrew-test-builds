# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261222.0.5721"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.5721/kopia-20261222.0.5721-macOS-x64.tar.gz"
    sha256 "4f2ddbd331c38f1b87452959952d8622adcb92f660f5f512c44abb1aae280d81"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.5721/kopia-20261222.0.5721-macOS-arm64.tar.gz"
    sha256 "9b4aa8e9ab0482a55f676360b64d9651d1e2cf2d0a7295375743eeca940f8137"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.5721/kopia-20261222.0.5721-linux-x64.tar.gz"
    sha256 "0579a5dce5df2f8fe2152ccdfddb890a3d00f2c8aef6ecb9c74a86dbd6899963"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.5721/kopia-20261222.0.5721-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.5721/kopia-20261222.0.5721-linux-arm64.tar.gz"
    sha256 "f76739698872517dbbcc314ec9b04956834d01e5228ac3487c8a66670e475c6b"
  end

  def install
    bin.install "kopia"
  end
end
