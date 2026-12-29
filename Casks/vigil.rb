cask "vigil" do
  version "1.29.2"

  arch arm: "aarch64"
  platform = "macos"

  sha256 arm: "832c951177b4fc3e88cd7fd24e639bb9c27a2e9f4bfb4b7b30f2284bf0af352c"

  url "https://github.com/crisp-oss/homebrew-tap/releases/download/vigil/vigil-#{version}-#{platform}-#{arch}.zip"
  name "vigil"
  name "Vigil"
  desc "Microservices Status Page. Monitors a distributed infrastructure and sends alerts (Slack, SMS, etc.)."
  homepage "https://github.com/valeriansaliou/vigil"

  depends_on macos: ">= :tahoe"

  binary "vigil"
end
