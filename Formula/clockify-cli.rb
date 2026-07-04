class ClockifyCli < Formula
  desc "A fast terminal client for Clockify time tracking — CLI, TUI, and prompt integration"
  homepage "https://github.com/BananaJam/clockify-cli"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.1/clockify-cli-aarch64-apple-darwin.tar.xz"
      sha256 "fe801d814abe19b7bcae3b0609241d7550ce5bddb85b2bbdfef6b3e5134c005e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.1/clockify-cli-x86_64-apple-darwin.tar.xz"
      sha256 "94a35e0213a4fc9ea8c71571228f0cb374b93e83cc9c40471c9c85557ff83d19"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.1/clockify-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3759e5fa308c0fe290251967fd6301c0e3663c4a02c7c1c18a3cec4f849db217"
    end
    if Hardware::CPU.intel?
      url "https://github.com/BananaJam/clockify-cli/releases/download/v0.1.1/clockify-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1dd9d4de5f039de4d97dac9e70b24b6d772dfd2f867bddd34495bbdcf6a62236"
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
