class T3Tui < Formula
  desc "Native terminal UI frontend for T3 Code"
  homepage "https://github.com/ducan-ne/t3.tui"
  version "0.1.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-arm64.tar.gz"
      sha256 "aeadad2e3711adb6d6b80b0c54d0c7f9d49a6e346efdd1f27cb352a7498a58e8"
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
      sha256 "bae7bc2b9a46a100619f97a639e71f93dd7277fdaa81815ee3ede858c46855db"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-linux-x64.tar.gz"
      sha256 "f6dd59357c2ca0efc45d8e9fd7ee93442f7ffd29f05550e4ad77b5af46ec3372"
    end
  end

  def install
    if OS.linux?
      # Resolve the dynamically linked libraries from Homebrew.
      libexec.install "t3-tui"
      (bin/"t3-tui").write_env_script libexec/"t3-tui",
        LD_LIBRARY_PATH: %w[brotli libuv openssl@3 zstd].map { |name| Formula[name].opt_lib }.join(":")
    else
      bin.install "t3-tui"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t3-tui --version")
  end
end
