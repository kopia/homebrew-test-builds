# typed: false
# frozen_string_literal: true

class Kopia < Formula
  desc "Fast and secure open source backup."
  homepage "https://kopia.io"
  version "20261223.0.184337"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.184337/kopia-20261223.0.184337-macOS-x64.tar.gz"
    sha256 "27f504d369cc5eae1ddd146bbee1114b692a8a4d71206c7661a55c2c34ccccf2"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.184337/kopia-20261223.0.184337-macOS-arm64.tar.gz"
    sha256 "dedca580ef7af7a07178cb5ab0ccf4e3ff0ed9eb144e5a3832729ba8de2f979c"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.184337/kopia-20261223.0.184337-linux-x64.tar.gz"
    sha256 "008fedb0c313bb10b29bbc1868567295932fc6e39f2a5159f432e1d757dde7cd"
  end
  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.184337/kopia-20261223.0.184337-linux-arm.tar.gz"
    sha256 ""
  end
  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/kopia/kopia-test-builds/releases/download/v20261223.0.184337/kopia-20261223.0.184337-linux-arm64.tar.gz"
    sha256 "bf75af2ae6fe3f7c50423a379fb8d11c3584f661a86901d5c023476ab3aec808"
  end

  def install
    bin.install "kopia"
  end
end
