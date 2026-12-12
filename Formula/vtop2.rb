class Vtop2 < Formula
  desc "Graphical activity monitor for the terminal, inspired by vtop"
  homepage "https://vtop2.teknova.com.vn/"
  version "0.1.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.8/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "f936dd53221e4e7766d01cd19ed978185e0ebc6d25059004cfbe4a5001795d7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.8/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "64b1d656c9591c05a04333dc20da30a02efd96336c789da15a6af4e7d734245e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.8/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "5c8cf93c4735941e8cb577c7a3c3dfce42e5228f23e61b67997fe876ad1be88e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.8/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b25a5d07403dfca78423d7a67fa1374cda348de0b2fcb8bb83c0591b05e60f06"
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
