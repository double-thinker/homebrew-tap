cask "teleopen" do
  version "0.1.10"
  sha256 "e87845b61bfe6fafc13a3d51b6a3cd5f9f8bf6ea14236057b2a0cc1c085d9123"

  url "https://github.com/double-thinker/teleopen/releases/download/v0.1.10/teleopen-0.1.10-macos-universal.zip"
  name "Teleopen"
  desc "Receive links and OAuth callbacks from paired devices over Tailscale"
  homepage "https://github.com/double-thinker/teleopen"

  depends_on macos: :sonoma

  app "Teleopen.app"
  binary "#{appdir}/Teleopen.app/Contents/MacOS/teleopen-core", target: "teleopen"
  caveats "Run teleopen install on each device, starting with the receiver. Open Teleopen.app to receive links on this Mac."
end
