cask "pail" do
  version "0.1.0"
  sha256 "7c32c6a7b2e5b21571b66942f79e5d18c0f7a84cc6e5ec53d7c4c84b3fc57c6a"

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
