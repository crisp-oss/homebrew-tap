cask "constellation" do
  version "1.16.0"

  arch arm: "aarch64"
  platform = "macos"

  sha256 arm: "a88cfc6e6be5205c8272d16d11bf7a0fcdaeddc0147d9ef6c623a8577d4be9f3"

  url "https://github.com/crisp-oss/homebrew-tap/releases/download/constellation/constellation-#{version}-#{platform}-#{arch}.zip"
  name "constellation"
  name "Constellation"
  desc "Pluggable authoritative DNS server. Entries can be added & removed from an HTTP REST API."
  homepage "https://github.com/valeriansaliou/constellation"

  depends_on macos: ">= :tahoe"

  binary "constellation"
end
