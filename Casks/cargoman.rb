cask "cargoman" do
  version "0.2.1-alpha"
  sha256 "3569e09c1cf7a3f007e0f8886f304152cefc1231fc7e617a66ee259da11c7d7b"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.2.1-alpha_aarch64.dmg"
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
