class T3Tui < Formula
  desc "Native terminal UI frontend for T3 Code"
  homepage "https://github.com/ducan-ne/t3.tui"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-darwin-arm64.tar.gz"
      sha256 "9babe26a038505be56877ac8106302150385a67faa1d03a0db81d08b154e9dcb"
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
      sha256 "d1e285160d0b837e110a840567109deed440f0272ae9eaa81ab11820353351f3"
    end
    on_intel do
      url "https://github.com/ducan-ne/t3.tui/releases/download/v#{version}/t3-tui-linux-x64.tar.gz"
      sha256 "80c1b5b74379a1ae644f9f10054999d65d1d934c54f9fc8a0ebc822a48e7c023"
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
