cask "alas-host" do
  version "0.24.24"

  on_arm do
    sha256 "931a49fafbefa2503c3fb0ff98ef6061493a2c07d8fc07f25ba7c74f056e5cbd"

    url "https://github.com/mrmans0n/alas/releases/download/v#{version}/alas-host-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "040330ddba5796be79a3a3a53c7e7fef1eef50844591fc308fe7104d757dd6e3"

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
