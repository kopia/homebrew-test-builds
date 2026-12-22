# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261222.0.60231"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.60231/kopia-20261222.0.60231-macOS-x64.tar.gz"
    sha256 "2347845fcc26895dac90ab32f5e8a2064787b0a5a9125937ab731af4326c31b9"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.60231/kopia-20261222.0.60231-macOS-arm64.tar.gz"
    sha256 "bc9f6a4ea1894cbb444c4ec4f85bd04a310985fb173f9c084887b7e8214b3938"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.60231/kopia-20261222.0.60231-linux-x64.tar.gz"
    sha256 "6ae7cdc3fe05d993a9e98fcb09bfeea8b839110413171306b7a5e6c3645a906c"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.60231/kopia-20261222.0.60231-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261222.0.60231/kopia-20261222.0.60231-linux-arm64.tar.gz"
    sha256 "b4d40c24d9c260434dd9b43251d6e141af6ec1ddc1727b77e32a09315c18d9f3"
  end

  def install
    bin.install "kopia"
  end
end
