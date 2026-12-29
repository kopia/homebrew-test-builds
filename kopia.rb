# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261229.0.210846"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.210846/kopia-20261229.0.210846-macOS-x64.tar.gz"
    sha256 "9a686ceda14e51ee3ef1de846b925acc00ac206086ba8b22ede9beeda05ab1b3"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.210846/kopia-20261229.0.210846-macOS-arm64.tar.gz"
    sha256 "e9eeead55a0840d46c12fd73babd6335d7a168595c7be434fd9c7909269ed497"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.210846/kopia-20261229.0.210846-linux-x64.tar.gz"
    sha256 "3dafb27ca15378256016d1ac5ecf2293b36765f1c152f47863f876918a8d5232"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.210846/kopia-20261229.0.210846-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261229.0.210846/kopia-20261229.0.210846-linux-arm64.tar.gz"
    sha256 "75d82a2f51e9584580a8a2896910422d4a8a5212c54aed2b6a5c527a760479ce"
  end

  def install
    bin.install "kopia"
  end
end
