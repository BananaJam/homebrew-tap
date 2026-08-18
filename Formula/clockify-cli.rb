class ClockifyCli < Formula
  desc "Fast terminal client for Clockify time tracking with CLI, TUI, and prompts"
  homepage "https://github.com/BananaJam/clockify-cli"
  version "1.0.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-aarch64-apple-darwin.tar.xz"
      sha256 "9a97388edc8a1f03f6fb35e1a1557707a888c9436925d5664ddb52c16333ea0d"
    end
    on_intel do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-x86_64-apple-darwin.tar.xz"
      sha256 "0e92a074a52070d4a3929030269299886f7999e4336bafb553da258c02c78cd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "be32f5d7e387330cf67217eb75cf6f379a81410091f3b27a87308da50ded073d"
    end
    on_intel do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9078d65866c42a6b96206f1698df7c319bcce9d2055284eebd39350c6924fb50"
    end
  end

  def install
    bin.install "clockify"

    mandir = buildpath/"man"
    system bin/"clockify", "man", "--dir", mandir
    man1.install Dir[mandir/"*.1"]

    generate_completions_from_executable(bin/"clockify", "completions")

    # Homebrew's helper currently generates Bash, Fish, and Zsh only.
    # Nushell discovers package-provided startup files in this directory.
    nu_dir = share/"nushell/vendor/autoload"
    nu_dir.mkpath
    (nu_dir/"clockify.nu").write Utils.safe_popen_read(bin/"clockify", "completions", "nushell")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clockify --version")
  end
end
