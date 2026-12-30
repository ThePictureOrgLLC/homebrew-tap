cask "datewell" do
  version "1.18.6"
  sha256 "1f6d77129d7f3f05cf8a4060e317c5a54a5acbaf399743dc59187f18bdf1c4f5"

  url "https://pictureorg-keys.thepictureorg.workers.dev/release/datewell/ThePictureOrg-Datewell-Mac-#{version}.zip"
  name "Datewell"
  desc "Sets each photo's Date Taken from the date in its file name, a camera date stamp or a date printed on the border"
  homepage "https://thepictureorg.com/datewell"

  livecheck do
    url "https://pictureorg-keys.thepictureorg.workers.dev/latest.json"
    strategy :json do |json|
      json["datewell"]["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  installer script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/Install Datewell.app/Contents/Resources/launcher.sh", "--silent"],
  }

  uninstall script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/Uninstall Datewell.app/Contents/Resources/launcher.sh", "--silent"],
  }

  zap trash: [
    "~/Library/Application Support/ThePictureOrg/Datewell",
  ]

  caveats <<~EOS
    Datewell runs as a free 21-day trial. Buy a license key at https://thepictureorg.com/tools#buy
  EOS
end
