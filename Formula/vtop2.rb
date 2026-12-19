class Vtop2 < Formula
  desc "Graphical activity monitor for the terminal, inspired by vtop"
  homepage "https://vtop2.teknova.com.vn/"
  version "0.1.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.9/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "b318738221ffcaf8ae46aceceee0aa600d66533766b20dd70ac1e5bc0fe2c0d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.9/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "c7cf0422cf03ac4ff0e57e7c17536956a1aeec1d3bf5f7b2ffce304cbd058061"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.9/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e54017ef0ad844f3f9d6ee13fce1bd000e0f387c6a9b024d301903b6bd65d88f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.9/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "405a50572f90751d4c924926ea913438725faa73b3cb8d7779226f970b1b954d"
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
