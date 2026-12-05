cask "cargoman" do
  version "0.3.0-alpha"
  sha256 "f5476641c83e8ca1036774ecd28bb6c79438ab099c948e8dc3427568cbdc156a"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.3.0-alpha_aarch64.dmg"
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
