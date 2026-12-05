class CargomanCli < Formula
  desc "Fast, standalone Rust CLI companion for running Cargoman API collections"
  homepage "https://github.com/thecoderacer/cargoman"
  version "0.2.0-alpha"
  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/cargoman-cli-macos-arm64.tar.gz"
  sha256 "ffe9ba60edb0e9596541ea8d932651dfb7e71a8102028bf58efe7ae9e916f356"
  license "MIT"

  def install
    bin.install "cargoman-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargoman-cli --version")
  end
end
