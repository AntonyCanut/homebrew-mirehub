cask "mirehub" do
  version "0.1.45"

  on_arm do
    sha256 "c91621bddc75694171220c84aeccf89a863d4cb5689a80228aadf015700b4be2"
    url "https://github.com/AntonyCanut/Mirehub/releases/download/v#{version}/Mirehub-#{version}-arm64.dmg"
  end

  on_intel do
    sha256 "0f509268b2b145b99fa379e1ac019f91b2dd4d5b6b4c07b38d7d528bfb393e75"
    url "https://github.com/AntonyCanut/Mirehub/releases/download/v#{version}/Mirehub-#{version}.dmg"
  end

  name "Mirehub"
  desc "Kanban-driven development workspace powered by Claude AI"
  homepage "https://github.com/AntonyCanut/Mirehub"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Mirehub.app"

  zap trash: [
    "~/Library/Application Support/Mirehub",
    "~/Library/Preferences/com.akc.mirehub.plist",
    "~/Library/Caches/com.akc.mirehub",
  ]
end
