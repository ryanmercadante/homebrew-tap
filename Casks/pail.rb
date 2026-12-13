cask "pail" do
  version "0.3.0"
  sha256 "68a2742814732b59f2554b7c564682c9b338d70ccfbb424144c8ea6fbe124497"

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
