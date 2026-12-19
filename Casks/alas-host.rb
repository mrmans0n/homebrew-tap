cask "alas-host" do
  version "0.24.21"

  on_arm do
    sha256 "f4bf7a98362652c15f0dab9abe0ab3519b9cb53bb836e2b3c6911e2f39c6eb40"

    url "https://github.com/mrmans0n/alas/releases/download/v#{version}/alas-host-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "58a1d1f77c423b12d93878d36ab193596907bf2ff7ca8ff4c64776254db9e41c"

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
