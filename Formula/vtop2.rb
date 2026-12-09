class Vtop2 < Formula
  desc "A graphical activity monitor for the command line, inspired by vtop"
  homepage "https://github.com/voquanghoa/vtop2#readme"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.3/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "734be2df533c24d81bbfe1a30f0490c01a0e4e413eb42ea63b76086d6b98b8f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.3/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "dc87bd347b5b0d9c46115471b1e3b2ab11cb7ed6cabc722851c75a5e5b9f0a14"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.3/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "dce75ebe9748709942002642254db327ba55017636bb2c637f1a7ca2ab635f9e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.3/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "f03a3f8898ba9bb45aeecf901b192ec4358dad2205b39d43c99e03fd3649c6e3"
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
