cask "pivotwell" do
  version "1.0.32"
  sha256 "b001f56cc458bf7f94df2fe7ac3dc59dd1800769fccc8438d6ef6ac4d9f09cbc"

  url "https://pictureorg-keys.thepictureorg.workers.dev/release/rotationcheck/ThePictureOrg-Pivotwell-Mac-#{version}.zip"
  name "Pivotwell Photo Rotation Check"
  desc "Finds sideways and upside-down photos and turns copies, never your originals"
  homepage "https://thepictureorg.com/pivotwell"

  livecheck do
    url "https://pictureorg-keys.thepictureorg.workers.dev/latest.json"
    strategy :json do |json|
      json["rotationcheck"]["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  installer script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/Install Pivotwell.app/Contents/Resources/launcher.sh", "--silent"],
  }

  uninstall script: {
    executable: "/bin/bash",
    args:       ["#{staged_path}/Uninstall Pivotwell.app/Contents/Resources/launcher.sh", "--silent"],
  }

  zap trash: [
    "~/Library/Application Support/ThePictureOrg/Pivotwell",
  ]

  caveats <<~EOS
    Pivotwell runs as a free 21-day trial. Buy a license key at https://thepictureorg.com/tools#buy
  EOS
end
