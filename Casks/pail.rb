cask "pail" do
  version "0.4.0"
  sha256 "074c028b054e9d0f6a4c4dff23aabffe4791ba6ad2a593b935c5bc72d6cf6996"

  url "https://github.com/ryanmercadante/pail/releases/download/v#{version}/Pail-#{version}-macos-universal.zip"
  name "Pail"
  desc "Manager for Docker Sandboxes"
  homepage "https://github.com/ryanmercadante/pail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on cask: "docker/tap/sbx"
  depends_on :macos

  app "Pail.app"

  zap trash: [
    "~/Library/Application Support/dev.pail.Pail",
    "~/Library/Application Support/dev.ryanmerc.Pail",
  ]
end
