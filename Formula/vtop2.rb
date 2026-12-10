class Vtop2 < Formula
  desc "Graphical activity monitor for the terminal, inspired by vtop"
  homepage "https://github.com/voquanghoa/vtop2#readme"
  version "0.1.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.6/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "6bf285beba13afea1ed94f91dd396df774d2732abb8ae6415f16913f73f83c7f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.6/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "b1e1008f934be38e3f149bdfadd3e2bc2cc0551a65514b02bb1b70c852a8f4d9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.6/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "02c22251471b50256857dc85902fa3ed909b398c7bcf18c3e44a880225f8cbbe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.6/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "7b5c9a63cd1b9c5760e1a542e9da6c1709927ea20dea57bd9cffa0e206141e76"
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
