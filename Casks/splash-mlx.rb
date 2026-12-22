cask "splash-mlx" do
  version "1.8.4"
  sha256 "dacae6e179f2ab213ff98ad99d07ed539be5e6b147a3ecab64af548acc723d15"

  url "https://github.com/mmmrt/splash-mlx/releases/download/v#{version}/SplashMLX-#{version}-arm64.zip",
      verified: "github.com/mmmrt/splash-mlx/"
  name "SplashMLX"
  desc "Menu bar switchboard for local inference on Apple silicon"
  homepage "https://github.com/mmmrt/splash-mlx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "SplashMLX.app"

  caveats <<~EOS
    SplashMLX is only the menu-bar front end; install at least one engine, e.g.:
      brew install incoai/tap/splash
    The app is ad-hoc signed (not notarized). If macOS blocks the first launch,
    allow it in System Settings > Privacy & Security, or clear the quarantine flag:
      xattr -dr com.apple.quarantine "#{appdir}/SplashMLX.app"
  EOS
end
