class Kramli < Formula
  desc "CLI client for the Kramli shopping & todo list app"
  homepage "https://github.com/SpotlightForBugs/kramli-cli"
  version "0.1.21"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.21/kramli-aarch64-apple-darwin.tar.xz"
      sha256 "8375cd76f803b31250f9bf9b7016fcdc04bee9fad5961430d1baef4f946d6a80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.21/kramli-x86_64-apple-darwin.tar.xz"
      sha256 "5bead9cbdbdfc29944eb04a179413f27d97e83b48a69b0e5f507a20d05ad223f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.21/kramli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "de03596821c7afc80ea7f5b7c9f46065f5b269f1aa20b9774ad6c68ccd488a60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.21/kramli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "74f5482c0cff534093ca759be2f4f1bfbc4b7efb30ffe2735c4c865f3f3cd66e"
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
