cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261202040740-d0a59fc761c9"
  sha256 arm:          "5d640912254b9a4fb681aef3944df2c08ac2d342f8fb4e48e3508f1506a32e16",
         intel:        "077eb3a00ee4fe77a36d16c7282d09a015a53553e77065cc4b1086e1cde4cf7f",
         arm64_linux:  "7e08023c522d8d0701b51d34638346b7e1c159653bd18ab151cd3b0ffff7ebbd",
         x86_64_linux: "82e80c26866d76398af66da9f6e4de01906f2aee595f2b20f67acec3f3f1e754"

  url "https://dl.akuity.io/akuity-cli/v#{version}/#{os}/#{arch}/akuity"
  name "Akuity"
  desc "Management tool for the Akuity Platform"
  homepage "https://akuity.io/"

  livecheck do
    url "https://dl.akuity.io/akuity-cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
  end

  binary "akuity"

  zap trash: "~/.config/akuity"
end
