cask "teleopen" do
  version "0.1.8"
  sha256 "48625785363c52d6cdf848996fbebb7a2afbd0bacd5a61469d9413ab6b92967b"

  url "https://github.com/double-thinker/teleopen/releases/download/v0.1.8/teleopen-0.1.8-macos-universal.zip"
  name "Teleopen"
  desc "Receive links and OAuth callbacks from paired devices over Tailscale"
  homepage "https://github.com/double-thinker/teleopen"

  depends_on macos: :sonoma

  app "Teleopen.app"
  binary "#{appdir}/Teleopen.app/Contents/MacOS/teleopen-core", target: "teleopen"
  caveats "Run teleopen install on each device, starting with the receiver. Open Teleopen.app to receive links on this Mac."
end
