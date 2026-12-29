cask "bloom" do
  version "1.41.1"

  arch arm: "aarch64"
  platform = "macos"

  sha256 arm: "ccb8b85a1a9abcf244136f3d9e81717b9afd9384a6268f7af6fb823906499095"

  url "https://github.com/crisp-oss/homebrew-tap/releases/download/bloom/bloom-#{version}-#{platform}-#{arch}.zip"
  name "bloom"
  name "Bloom"
  desc "HTTP REST API caching middleware, to be used between load balancers and REST API workers."
  homepage "https://github.com/valeriansaliou/bloom"

  depends_on macos: ">= :tahoe"

  binary "bloom"
end
