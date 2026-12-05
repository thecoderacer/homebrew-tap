cask "cargoman" do
  version "0.1.1-alpha"
  sha256 "b7095a7670445008be744e99a54a365e5419315b910bbd50f8b2486edeb900f9"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.1.1-alpha_aarch64.dmg"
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
