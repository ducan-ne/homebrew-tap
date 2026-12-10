class T3Tui < Formula
  desc "Native terminal UI frontend for T3 Code"
  homepage "https://github.com/ducan-ne/t3.tui"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-arm64.tar.gz"
      sha256 "4d7ce63ca6cce7b22b2d2f29b797afc946d64f3edd1d397310043859e0d5426b"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-x64.tar.gz"
      sha256 "2bcc06299fc380b18bc4c8b8d5804e0a12f62ebdaae2b4b057025c4de8c6b7c8"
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
      sha256 "066a3c1111e3402a411142ba53274d66da6beb3c03bc3ffd75a41ac3773d8b79"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-linux-x64.tar.gz"
      sha256 "0f019ced7c45957121192b36d340ef54bfe8037c84e223abccb0ab9073598fe0"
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
