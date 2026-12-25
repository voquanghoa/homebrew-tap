class Lich < Formula
  desc "Vietnamese lunisolar calendar for the terminal"
  homepage "https://github.com/voquanghoa/lich#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/lich/releases/download/v0.1.0/lich-aarch64-apple-darwin.tar.xz"
      sha256 "ab599301dcc4426bfa8945a7e1846951547ff51ae93bddd762b6f1c09ffa7466"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/lich/releases/download/v0.1.0/lich-x86_64-apple-darwin.tar.xz"
      sha256 "9e2594690f615541028764869458dc23a73169ea733813b0e56af10db6b4ddf8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/lich/releases/download/v0.1.0/lich-aarch64-unknown-linux-musl.tar.xz"
      sha256 "cd950283ab20729caf4fcc3526a9f504989e267f6f05079f03c9a3c68bce7324"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/lich/releases/download/v0.1.0/lich-x86_64-unknown-linux-musl.tar.xz"
      sha256 "34d01406adf9831e50255e2ced4886f8bef45b85101812d881fb0910fe7ab69b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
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
      bin.install "lich"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lich"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lich"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lich"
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
