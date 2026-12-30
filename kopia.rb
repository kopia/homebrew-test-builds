# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261230.0.1529"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261230.0.1529/kopia-20261230.0.1529-macOS-x64.tar.gz"
    sha256 "934db53de1110b1b43085596c17c27e2d0c3db4547f312ca1ac4756d8051c790"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261230.0.1529/kopia-20261230.0.1529-macOS-arm64.tar.gz"
    sha256 "eee23ccb7e50ba6aa5ebf774f1c72a0371908665e2e4118de3f4e06ee6134576"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261230.0.1529/kopia-20261230.0.1529-linux-x64.tar.gz"
    sha256 "25b38274f15b9ac0241b6baea17751c8fd6bfb2d4e469169c77eeaaa054598b5"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261230.0.1529/kopia-20261230.0.1529-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261230.0.1529/kopia-20261230.0.1529-linux-arm64.tar.gz"
    sha256 "238dcf085be581ff1f49b8cd93fe2be6dc3e700235acb6aa14b761247dda67f7"
  end

  def install
    bin.install "kopia"
  end
end
