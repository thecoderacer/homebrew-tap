cask "cargoman" do
  version "0.3.1-alpha"
  sha256 "ca23a2f46d32c648fbdf55d4e6aa555b63835aae534ed88ca408d783d044097c"

  url "https://github.com/thecoderacer/cargoman/releases/download/v#{version}/Cargoman_0.3.1-alpha_aarch64.dmg"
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
