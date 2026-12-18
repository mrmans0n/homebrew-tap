cask "alas-host" do
  version "0.24.20"

  on_arm do
    sha256 "6f27291bd8a8b699e6c6a0060a9d9e58c40e29c53ee14654ad1efabff8719d63"

    url "https://github.com/mrmans0n/alas/releases/download/v#{version}/alas-host-#{version}-arm64.zip"
  end
  on_intel do
    sha256 "b32cd00b679ec2586f7930c3b7f6d25c1bd095413345a9f2f778611966bb3c87"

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
