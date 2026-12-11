class Vtop2 < Formula
  desc "Graphical activity monitor for the terminal, inspired by vtop"
  homepage "https://github.com/voquanghoa/vtop2#readme"
  version "0.1.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.7/vtop2-aarch64-apple-darwin.tar.xz"
      sha256 "eb86db22a7e697a381108163cb481abd51617280be2a6d3c434c2420b766fc8a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.7/vtop2-x86_64-apple-darwin.tar.xz"
      sha256 "f32d3ba6362552b430c23b71ca3b1c0836674e6ba2af3d51bbb8b1efc9d512c3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.7/vtop2-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d85a5d72817be82aad365688344dbe590b29d06926377f3b8ffa5b5c2c904799"
    end
    if Hardware::CPU.intel?
      url "https://github.com/voquanghoa/vtop2/releases/download/v0.1.7/vtop2-x86_64-unknown-linux-musl.tar.xz"
      sha256 "74f7d91bb028847540f298210b3f37b2429a4bc0fc167b15a64698703af5adf7"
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
