class Kramli < Formula
  desc "CLI client for the Kramli shopping & todo list app"
  homepage "https://kram.li/cli"
  version "0.1.23"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.23/kramli-aarch64-apple-darwin.tar.xz"
      sha256 "01d11a193c74e09c9e5d9a13641837cd9dd314c0d9c0f07ed66976a456ceaf54"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.23/kramli-x86_64-apple-darwin.tar.xz"
      sha256 "75c39166cc0b89c7f55ffc3cfec0ad58e5b212bcc82fb21bc6657b3fb635227e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.23/kramli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "335d5ec7b5794feb329be9abb24a789480ed4f7760ee42c22db42049360c2324"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SpotlightForBugs/kramli-cli/releases/download/v0.1.23/kramli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9550e2075b9a3c39e1454849e3a3802bba2bd5fb59e79b0501733ad88ba51abb"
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
