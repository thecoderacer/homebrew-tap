class CargomanCli < Formula
  desc "Fast, standalone Rust CLI companion for running Cargoman API collections"
  homepage "https://github.com/thecoderacer/cargoman"
  version "0.2.0-alpha"
  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/cargoman-cli-macos-arm64.tar.gz"
  sha256 "6739777ab761ffc9d7fa0b843dc62df3896c20c834dc052392c6df29658df0a8"
  license "MIT"

  def install
    bin.install "cargoman-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargoman-cli --version")
  end
end
