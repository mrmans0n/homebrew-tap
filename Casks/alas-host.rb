cask "alas-host" do
  version "0.24.23"

  on_arm do
    sha256 "f85343249db526223144a1390be002f73697cede92ed7434d913beed7fa48bcc"

    url "https://github.com/mrmans0n/alas/releases/download/v#{version}/alas-host-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "d5835020e4d261d91bce92c22653a1b5dff6dd2ed7939e99687f3d57b8d3b8bf"

    url "https://github.com/mrmans0n/alas/releases/download/v#{version}/alas-host-#{version}-x86_64.zip"
  end

  name "Alas host"
  desc "Headless Alas host serving projects, sessions and runs"
  homepage "https://github.com/mrmans0n/alas"

  conflicts_with cask: "alas"
  depends_on macos: :sequoia

  binary "alas-host/alas-host"

  zap launchctl: [
        "io.nlopez.alas.host",
        "io.nlopez.alas.host.*",
      ],
      trash:     "~/Library/LaunchAgents/io.nlopez.alas.host*.plist"
end
