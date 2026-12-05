class CargomanCli < Formula
  desc "Fast, standalone Rust CLI companion for running Cargoman API collections"
  homepage "https://github.com/thecoderacer/cargoman"
  version "0.1.0-alpha"
  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/cargoman-cli-macos-arm64.tar.gz"
  sha256 "961b486b8f14dec3d023ebeabe0804e1ada90523f257b5425fb1d3b7552cb1c6"
  license "MIT"

  def install
    bin.install "cargoman-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargoman-cli --version")
  end
end
