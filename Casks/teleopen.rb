cask "teleopen" do
  version "0.1.9"
  sha256 "3e098edfc08cfa53c064467121823f34d728d48feb6407738e322e52108406eb"

  url "https://github.com/double-thinker/teleopen/releases/download/v0.1.9/teleopen-0.1.9-macos-universal.zip"
  name "Teleopen"
  desc "Receive links and OAuth callbacks from paired devices over Tailscale"
  homepage "https://github.com/double-thinker/teleopen"

  depends_on macos: :sonoma

  app "Teleopen.app"
  binary "#{appdir}/Teleopen.app/Contents/MacOS/teleopen-core", target: "teleopen"
  caveats "Run teleopen install on each device, starting with the receiver. Open Teleopen.app to receive links on this Mac."
end
