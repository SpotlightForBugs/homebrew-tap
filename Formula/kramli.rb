class Kramli < Formula
  desc "CLI client for the Kramli shopping & todo list app"
  homepage "https://kram.li/cli"
  version "0.1.25"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.25/kramli-aarch64-apple-darwin.tar.xz"
      sha256 "1ccb924424fede78888d21b5e231a63788d6dc34a6f2ff03ad64524420314694"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.25/kramli-x86_64-apple-darwin.tar.xz"
      sha256 "1b6ece152a295ef8874d7bb18343da8fcbada717692c5096ff4c3732646824f7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.25/kramli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b94893c0cd7477459b241451d35aa22de82ad67a6267a399f7d76394f8314dfa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.25/kramli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0c5db046240226e4370eaf8b0d0136f42bf9b66427ec95fa0ead5bbd652e3f5e"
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
