cask "sweepwell" do
  version "1.2.5"
  sha256 "07c50ff3aaff759cbea59ec53c43c097f71155383b2019b7ef1bcc78f657bf0f"

  url "https://pictureorg-keys.thepictureorg.workers.dev/release/sweepwright/ThePictureOrg-Sweepwell-Mac-#{version}.zip"
  name "Sweepwell Empty Folder Cleaner"
  desc "Finds and removes empty folders on photo drives, with a preview and a log"
  homepage "https://thepictureorg.com/sweepwell"

  livecheck do
    url "https://pictureorg-keys.thepictureorg.workers.dev/latest.json"
    strategy :json do |json|
      json["sweepwright"]["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Sweepwell/Sweepwell.app", target: "ThePictureOrg/Sweepwell.app"
  artifact "Sweepwell/Lightroom Plug-in/PictureOrgEmptyFolderCleaner.lrplugin",
           target: "~/Library/Application Support/Adobe/Lightroom/Modules/PictureOrgEmptyFolderCleaner.lrplugin"

  zap trash: [
    "~/Library/Application Support/ThePictureOrg/Sweepwell",
  ]
end
