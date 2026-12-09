class Vtop2 < Formula
  desc "A graphical activity monitor for the command line, inspired by vtop"
  homepage "https://github.com/voquanghoa/vtop2#readme"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.1/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "e40c518d484eca0bdabe55a58da1180be38639a9709628eb72b99c52e737eb66"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.1/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "707c8782b2d6f2eb57d1216f10f7c9386a6c4bf2f44f3c203656274390bc0b5c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.1/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "29d52f5c8abaf59af29bb562577928cc7b4944130757c3e48251755cec8d7afe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.1/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "cb709a97796a221f207f843b89533f9f1325f4c9c793bfeccca917938461b68d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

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

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
