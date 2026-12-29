cask "bloom" do
  version "1.41.0"

  arch arm: "aarch64"
  platform = "macos"

  sha256 arm: "4682e436cb0957dd37982012ad7ef2f393331b12a1289680318f3b35644eb246"

  url "https://github.com/crisp-oss/homebrew-tap/releases/download/bloom/bloom-#{version}-#{platform}-#{arch}.zip"
  name "bloom"
  name "Bloom"
  desc "HTTP REST API caching middleware, to be used between load balancers and REST API workers."
  homepage "https://github.com/valeriansaliou/bloom"

  depends_on macos: ">= :tahoe"

  binary "bloom"
end
