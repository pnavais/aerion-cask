cask "aerion" do
  version "0.3.7"

  # Choose the correct archive for Intel (amd64) vs Apple Silicon (arm64)
  if Hardware::CPU.intel?
    sha256 "49725b37f0a63359697529e27e62da262920ac7ad0629cdb7b85c1c47c20caa4"
    url "https://github.com/hkdb/aerion/releases/download/v0.3.7/Aerion-darwin-amd64.zip"
  else
    sha256 "a6525315d257b76709f6b36970f60030a3936dcf224004697c94148c181106ab"
    url "https://github.com/hkdb/aerion/releases/download/v0.3.7/Aerion-darwin-arm64.zip"
  end

  name "Aerion"
  desc "An Open Source Lightweight E-Mail Client"
  homepage "https://github.com/hkdb/aerion"

  app "Aerion.app"

  # Per upstream docs — clear extended attrs so Gatekeeper permits launch
  postflight do
    system_command "xattr",
                   args: ["-cr", "#{appdir}/Aerion.app"]
  end

  zap trash: [
    "~/Library/Application Support/aerion/",
    "~/Library/caches/Aerion/",
  ]

  depends_on macos: ">= :sequoia"
end
