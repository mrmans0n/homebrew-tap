cask "alas-host" do
  version "0.24.27"

  on_arm do
    sha256 "1241a8791532e42d574061f2b379c85d00ee1d58bcbcdec5f86b2c2af32c1f2f"

    url "https://github.com/mrmans0n/alas/releases/download/v#{version}/alas-host-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "6c97ac4ddc5c048bc66eaad31fc6c71a624f378aa58e73fb9e8025355d3bfc1c"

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
