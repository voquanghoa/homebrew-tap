class Vtop2 < Formula
  desc "Graphical activity monitor for the terminal, inspired by vtop"
  homepage "https://vtop2.teknova.com.vn/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.2.0/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "81a54928863edde545ec9865f8b32a6e75b72f2d105a707b767ddb055db5ae02"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.2.0/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "0757f7fa61d9293d489c0f8f462132f3e60c922368b6fa0a7877f12e71aeea3a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.2.0/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0ea98f65852bf8cdc3a9e0d5ec5b1e3cb54c9648bf881eb424f2c21b4a938636"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.2.0/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "8886a76738bf8b20b3c6030ddb4fcbce9f1a90b5293c1e1ec6c3b2c0e1267da6"
    end
  end
  license "MIT"

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "vtop2"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vtop2"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vtop2"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vtop2"
    end

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vtop2 --version")
  end
end
