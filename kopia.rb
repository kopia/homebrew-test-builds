# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261223.0.45543"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.45543/kopia-20261223.0.45543-macOS-x64.tar.gz"
    sha256 "33a743b22eb2cafe7450561cf70086808823f5987d9028ef62bba44600a18ffa"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.45543/kopia-20261223.0.45543-macOS-arm64.tar.gz"
    sha256 "d2c5c9153f16c5af38591f79dbfe0211cc6f331c27c207a2f43847d53e0937cb"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.45543/kopia-20261223.0.45543-linux-x64.tar.gz"
    sha256 "1f2f3046ebb740c4f7d1f7d541826614a1e9b64bf63b94db5b36ff762bf03a35"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.45543/kopia-20261223.0.45543-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.45543/kopia-20261223.0.45543-linux-arm64.tar.gz"
    sha256 "a4a17f0c1b350fb1489423c963d79519f1353df99fadcd8c022ec61ba076f399"
  end

  def install
    bin.install "kopia"
  end
end
