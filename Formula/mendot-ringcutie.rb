class MendotRingcutie < Formula
  desc "AI & offline loudness-based song/ringtone cutter CLI with interactive player"
  homepage "https://github.com/aldifayol/cli-daily-apps"
  version "0.1.0"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "node"
  depends_on "yt-dlp"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aldifayol/cli-daily-apps/releases/download/v#{version}/mendot-ringcutie-darwin-arm64.tar.gz"
      sha256 "REPLACE_WITH_DARWIN_ARM64_SHA256"
    else
      url "https://github.com/aldifayol/cli-daily-apps/releases/download/v#{version}/mendot-ringcutie-darwin-x64.tar.gz"
      sha256 "REPLACE_WITH_DARWIN_X64_SHA256"
    end
  end

  def install
    bin.install "mendot-ringcutie"
  end

  test do
    assert_match "mendot-ringcutie", shell_output("#{bin}/mendot-ringcutie --help")
  end
end
