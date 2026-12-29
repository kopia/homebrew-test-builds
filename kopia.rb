# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261229.0.10924"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.10924/kopia-20261229.0.10924-macOS-x64.tar.gz"
    sha256 "b580fe9977f6f6ba1a2539d77db0efb7250ec8a1229474a2764ec7b6dc374ac0"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.10924/kopia-20261229.0.10924-macOS-arm64.tar.gz"
    sha256 "cb855c0fabc8689d3adac60ed7b5ac7303c0d5ee03390694a0bdad50139b12a5"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.10924/kopia-20261229.0.10924-linux-x64.tar.gz"
    sha256 "f6b8881cb98f74b5fa7c37224b796c4c67ed3aab3a15a4201d1e330d7a4b58cd"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.10924/kopia-20261229.0.10924-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.10924/kopia-20261229.0.10924-linux-arm64.tar.gz"
    sha256 "424862e68e8ef9317227ffb148afe054426f9a9beb3d84407e58933e48fa5cc9"
  end

  def install
    bin.install "kopia"
  end
end
