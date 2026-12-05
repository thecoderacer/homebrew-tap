cask "cargoman" do
  version "0.1.0-alpha"
  sha256 "c4d72992b18968c26f647bfce590753b196f2e029857e95f894a6cf338c374cd"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.1.0-alpha_aarch64.dmg"
  name "Cargoman"
  desc "Fast, minimalist native macOS API client built with Rust and Tauri"
  homepage "https://github.com/thecoderacer/cargoman"

  app "Cargoman.app"

  zap trash: [
    "~/Library/Application Support/com.thecoderacer.cargoman",
    "~/Library/Caches/com.thecoderacer.cargoman",
    "~/Library/Preferences/com.thecoderacer.cargoman.plist",
  ]
end
