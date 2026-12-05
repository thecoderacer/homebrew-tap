cask "cargoman" do
  version "0.2.0-alpha"
  sha256 "4735247081c120a3872a9e341545e84f399001858658d6b14cfe0d4b7d538ea6"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.2.0-alpha_aarch64.dmg"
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
