cask "pail" do
  version "0.3.1"
  sha256 "438069dccd12305fca3c7f58bc041e388806b8fb7fa3439b41778d34d1952126"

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
