cask "kvrocks" do
  version "2.16.0"

  arch arm: "aarch64"
  platform = "macos"

  sha256 arm: "77cdf3e8fff35add580c3385efc1790db00439699e29d862570876717be46e2d"

  url "https://github.com/crisp-oss/homebrew-tap/releases/download/kvrocks/kvrocks-#{version}-#{platform}-#{arch}.zip"
  name "kvrocks"
  name "Apache Kvrocks™"
  desc "A distributed key value NoSQL database that uses RocksDB as storage engine and is compatible with Redis protocol"
  homepage "https://kvrocks.apache.org"

  depends_on macos: ">= :tahoe"

  binary "kvrocks"
end
