class T3Tui < Formula
  desc "Native terminal UI frontend for T3 Code"
  homepage "https://github.com/ducan-ne/t3.tui"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-arm64.tar.gz"
      sha256 "73a02733cfd5b9673c3bc6306de1e9275c403c5c4f7895bf3ce672252436227e"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-x64.tar.gz"
      sha256 "c97ed067da0e2daa0ad9113c956145af09b9cde0c610c9e292c5f8c1e26d95ca"
    end
  end

  on_linux do
    # The Linux build links these dynamically (macOS builds link them statically).
    depends_on "brotli"
    depends_on "libuv"
    depends_on "openssl@3"
    depends_on "zstd"

    on_arm do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-linux-arm64.tar.gz"
      sha256 "2811d2baf8853d7e1c3d755d8f58b7e81592888683348e4714e94a24dc1f23a6"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-linux-x64.tar.gz"
      sha256 "920cbcf6c3b063683e24447bd1a760ad35d65482fa421436e6db646b70542ac8"
    end
  end

  def install
    # The binary loads its native libraries from its own directory, so keep everything together
    # in libexec and expose a wrapper rather than a symlink.
    libexec.install Dir["*"]
    env = {}
    if OS.linux?
      env[:LD_LIBRARY_PATH] = %w[brotli libuv openssl@3 zstd].map { |name| Formula[name].opt_lib }.join(":")
    end
    (bin/"t3-tui").write_env_script libexec/"t3-tui", env
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t3-tui --version")
  end
end
