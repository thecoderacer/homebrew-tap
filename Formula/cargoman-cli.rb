class CargomanCli < Formula
  desc "Fast, standalone Rust CLI companion for running Cargoman API collections"
  homepage "https://github.com/thecoderacer/cargoman"
  version "0.3.0-alpha"
  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/cargoman-cli-macos-arm64.tar.gz"
  sha256 "bcb9ef578448125c9614b74d2079c7cb30dd4d7b8c8dac43a6c73c1bfc4d8645"
  license "MIT"

  def install
    bin.install "cargoman-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargoman-cli --version")
  end
end
