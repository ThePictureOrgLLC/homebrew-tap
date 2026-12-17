cask "datewell" do
  version "1.18.3"
  sha256 "12ca99af0e9fc76a4512fdd5f5aa3fee0cea71775b97c085b17990d7ade4e2dd"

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
