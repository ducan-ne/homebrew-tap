class T3Tui < Formula
  desc "Native terminal UI frontend for T3 Code"
  homepage "https://github.com/ducan-ne/t3.tui"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-arm64.tar.gz"
      sha256 "9ddc067140ebb2d680f94a472e49193ad81ea7ebf292176b24c443583f01f2dc"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-x64.tar.gz"
      sha256 "dbecfe204e97d09d2f78da95bfb8a278dc13a7d93f18f183f2cf1179c28feb49"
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
      sha256 "f09c4bb62be340296e806bf1ce6900eea132db1dea9fe255b4d87c91df80db77"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-linux-x64.tar.gz"
      sha256 "b438a76e1b2568a7f4293451f18d97847a475bd0a1b1b82f15a09e1c4608ded5"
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
