class Kramli < Formula
  desc "CLI client for the Kramli shopping & todo list app"
  homepage "https://kram.li/cli"
  version "0.1.27"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.27/kramli-aarch64-apple-darwin.tar.xz"
      sha256 "087f76327ce9d088d9e8f0940fd067848d3bc5dd71b36f8e290594d10dba6c56"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.27/kramli-x86_64-apple-darwin.tar.xz"
      sha256 "583418b0bc0e6b0c0ccc3eddf8cfbc0db91d2515be8b91959ffcb549cc763ba9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.27/kramli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "be9626604df86aafa9ec236470f78ff6bb5bcd8f70b4ab0c7db02c6cdb98203e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.27/kramli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "da8d107b427cfe473abd9ad0bfa9e42190fb93d20f14c5d30e2abf501fac086e"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "kramli"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "kramli"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "kramli"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "kramli"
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
