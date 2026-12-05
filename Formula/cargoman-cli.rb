class CargomanCli < Formula
  desc "Fast, standalone Rust CLI companion for running Cargoman API collections"
  homepage "https://github.com/thecoderacer/cargoman"
  version "0.2.1-alpha"
  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/cargoman-cli-macos-arm64.tar.gz"
  sha256 "1b570ec96102f6332c441ff4553b09a8fe4206bc40cb37032a607a5c9f6f20df"
  license "MIT"

  def install
    bin.install "cargoman-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargoman-cli --version")
  end
end
