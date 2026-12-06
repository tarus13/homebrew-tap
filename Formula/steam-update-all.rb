class SteamUpdateAll < Formula
  desc "Update All button for the Steam client's Downloads page (desktop and Big Picture)"
  homepage "https://github.com/tarus13/steam-update-all"
  url "https://github.com/tarus13/steam-update-all/releases/download/v1.3/steam-update-all-1.3-linux"
  version "1.3"
  sha256 "f039320b12f352d34e938d415bf38656385982734963ece7dad8ca57f42b96ee"
  license "MIT"

  depends_on :linux

  def install
    bin.install "steam-update-all-1.3-linux" => "steam-update-all"
  end

  def caveats
    <<~EOS
      Turn the Update All button on for your user with:
        steam-update-all install
      Then fully quit Steam (Steam menu > Exit) and open it again.
      Before uninstalling, run: steam-update-all uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/steam-update-all --version")
  end
end
