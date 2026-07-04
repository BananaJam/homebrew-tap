class ClockifyCli < Formula
  desc "A fast terminal client for Clockify time tracking — CLI, TUI, and prompt integration"
  homepage "https://github.com/BananaJam/clockify-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.0/clockify-cli-aarch64-apple-darwin.tar.xz"
      sha256 "7921f7e9cb9ffa75450d12ad789e2b86bc0d06a5aa478b832263cc884027c12f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.0/clockify-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a843e585c85a74f7ea79c3e5cb7728dbe35b40cb9eaf272d22b2da49fe6c988a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.0/clockify-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bed0fde0e1c321438a64a0b9bb80f5c44eb5caed0bdcf83f3550611444f05804"
    end
    if Hardware::CPU.intel?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.0/clockify-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "35ff529fac7c6e97d8625917c01d5049a2e27b79306d19a5e73ce629b45572fb"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
    bin.install "clockify" if OS.mac? && Hardware::CPU.arm?
    bin.install "clockify" if OS.mac? && Hardware::CPU.intel?
    bin.install "clockify" if OS.linux? && Hardware::CPU.arm?
    bin.install "clockify" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
