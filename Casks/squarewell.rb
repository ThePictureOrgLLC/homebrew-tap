cask "squarewell" do
  version "1.6.110"
  sha256 "f3715af33aea90f037b3c29257ee1db3915a080c9adf5b73c9e620426a1fe629"

  url "https://pictureorg-keys.thepictureorg.workers.dev/release/autocrop/ThePictureOrg-Squarewell-Mac-#{version}.zip"
  name "Squarewell Auto Crop & Straighten"
  desc "Finds every photo on a scan, straightens it and sets a clean crop"
  homepage "https://thepictureorg.com/squarewell"

  livecheck do
    url "https://pictureorg-keys.thepictureorg.workers.dev/latest.json"
    strategy :json do |json|
      json["autocrop"]["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  installer script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/Install Squarewell.app/Contents/Resources/launcher.sh", "--silent"],
  }

  uninstall script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/Uninstall Squarewell.app/Contents/Resources/launcher.sh", "--silent"],
  }

  zap trash: [
    "~/Library/Application Support/ThePictureOrg/Squarewell",
  ]

  caveats <<~EOS
    Squarewell runs as a free 21-day trial. Buy a license key at https://thepictureorg.com/tools#buy
  EOS
end
