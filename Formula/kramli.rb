class Kramli < Formula
  desc "CLI client for the Kramli shopping & todo list app"
  homepage "https://kram.li/cli"
  version "0.1.24"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.24/kramli-aarch64-apple-darwin.tar.xz"
      sha256 "c5663c09a73a34b53daaae604a81b8f0da14b10558436e4ee582b5e2fbf9b26d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.24/kramli-x86_64-apple-darwin.tar.xz"
      sha256 "f4171c6da5f453b8f7e6082045ff0c041f80b0306f8240705c173a58fd7de48b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.24/kramli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8e3e006dd90d645bc0d3cfcd7207126ecf3736833678a5f38effafb177d8a10b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.24/kramli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "783307e625786d62dffea69d3c28f88faf9cbc05a0a29084d96bf1cc4c715f47"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
