cask "cargoman" do
  version "0.3.2-alpha"
  sha256 "fbe68381afe9cd086007665a14b5f7591d82cb865199c8b11651374c0cb944d3"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.3.2-alpha_aarch64.dmg"
  name "Cargoman"
  desc "Fast, minimalist native macOS API client built with Rust and Tauri"
  homepage "https://github.com/thecoderacer/cargoman"

  app "Cargoman.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Cargoman.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.thecoderacer.cargoman",
    "~/Library/Caches/com.thecoderacer.cargoman",
    "~/Library/Preferences/com.thecoderacer.cargoman.plist",
  ]
end
