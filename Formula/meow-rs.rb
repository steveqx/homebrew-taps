class MeowRs < Formula
  desc "High-performance Rust implementation of the mihomo proxy kernel"
  homepage "https://github.com/meow-rs/meow-rs"
  version "0.32.0"
  license "MIT"

  url "https://github.com/meow-rs/meow-rs/releases/download/v#{version}/meow-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "2f2897ab38503f99ead962e1222b0f0ddf590797de2f16b01fb17fc17b9ac1f4"

  depends_on :macos

  def install
    odie "meow-rs is only available for Apple Silicon macOS" unless OS.mac? && Hardware::CPU.arm?
    
    bin.install "meow", "meow-cli"
    (etc/"meow-rs").mkpath
  end

  def caveats
    <<~EOS
      The Homebrew service reads its configuration from:
        #{etc}/meow-rs/config.yaml

      Create that file before starting the service with `brew services start meow-rs`.
      The `meow-cli` command is also installed for controlling a running instance.
    EOS
  end

  service do
    run [opt_bin/"meow", "-f", etc/"meow-rs/config.yaml"]
    working_dir etc/"meow-rs"
    keep_alive true
    log_path var/"log/meow-rs.log"
    error_log_path var/"log/meow-rs-error.log"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end
end
