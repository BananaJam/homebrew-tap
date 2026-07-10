class ClockifyCli < Formula
  desc "Fast terminal client for Clockify time tracking with CLI, TUI, and prompts"
  homepage "https://github.com/BananaJam/clockify-cli"
  version "1.0.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-aarch64-apple-darwin.tar.xz"
      sha256 "05d9d8c041921803ba28ff6f67a7385dcbaabf988d36a620f84f1c36d98bb4fa"
    end
    on_intel do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f2ac3d3b5e48028ec3863724982b2456b2a8c33cfbdb8958d8aa691a24933c59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b32a7f8cb7612cb038d87a9d6e1f51fc18c5243d74d0f17ac504ba4edff9e19d"
    end
    on_intel do
      url "https://github.com/BananaJam/clockify-cli/releases/download/v#{version}/clockify-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "057873b890d9658ac9ec22f4967c2e2873be39e94112ec18cd6e4b4f1a7f786a"
    end
  end

  def install
    bin.install "clockify"

    mandir = buildpath/"man"
    system bin/"clockify", "man", "--dir", mandir
    man1.install Dir[mandir/"*.1"]

    generate_completions_from_executable(bin/"clockify", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clockify --version")
  end
end
