class Routectl < Formula
  desc "Local endpoint that routes LLM API requests across providers"
  homepage "https://github.com/meepolabs/routectl"
  version "0.10.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/meepolabs/routectl/releases/download/v0.10.0/routectl-0.10.0-macos-aarch64"
      sha256 "aaf5a20b6974ff864018ff4c601a09e3e8e4726ca22cd841e7cf768cc67ef898"
    end

    # Homebrew loads the formula on every platform and fails to load one
    # without a url, so Intel macs get one; the arm64 requirement above
    # refuses the install before anything is downloaded.
    on_intel do
      url "https://github.com/meepolabs/routectl/releases/download/v0.10.0/routectl-0.10.0-macos-aarch64"
      sha256 "aaf5a20b6974ff864018ff4c601a09e3e8e4726ca22cd841e7cf768cc67ef898"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/meepolabs/routectl/releases/download/v0.10.0/routectl-0.10.0-linux-x86_64"
      sha256 "0299e7c486e768f70c60a185cd706bc064af0f7f20a7040258e07d19e94f8a8e"
    end

    on_arm do
      url "https://github.com/meepolabs/routectl/releases/download/v0.10.0/routectl-0.10.0-linux-aarch64"
      sha256 "b02a0aa204924b6f91b29ee98568a1923a2708234b15b6828de53fbe631c4a84"
    end
  end

  def install
    bin.install File.basename(stable.url) => "routectl"
  end

  def caveats
    <<~EOS
      On Linux, routectl needs glibc 2.35 or later.

      `brew services` does not inherit your shell environment, so `env://`
      credential references fail there. Use a `file://` reference or an
      `oauth://` login instead.
    EOS
  end

  service do
    run [opt_bin/"routectl", "serve"]
    keep_alive true
    log_path var/"log/routectl.log"
    error_log_path var/"log/routectl.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/routectl --version")
  end
end
