class Vtop2 < Formula
  desc "A graphical activity monitor for the command line, inspired by vtop"
  homepage "https://github.com/voquanghoa/vtop2#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.0/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "882df10b87afe5e2ae24ae709b6316c7f46e783605330490906e34ab6671bfa2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.0/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "fd097868fa0bbf48765dfc5a54774c7f60eaee2de85420849bff183d7b10d0a4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.0/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "694cdee42c003ba09d3d5bacad06eecfca9d60f535e31c708b6fd81b30312192"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.0/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "84987c6515104660576043b0ec39f767695e09d18b89d61512fc2e23d3091f00"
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
