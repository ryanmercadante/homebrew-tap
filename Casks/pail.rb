cask "pail" do
  version "0.1.1"
  sha256 "6967db173490f1a0ea0617e64587434c7f1c70728a4d92f5682fc68bdfaeee63"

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
