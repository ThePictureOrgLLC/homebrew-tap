cask "squarewell" do
  version "1.6.115"
  sha256 "a43078a173f67e244eeacc3d41aeacf4786d8ceec0e0578cb28a9f129d71239e"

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
