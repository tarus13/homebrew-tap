class SteamUpdateAll < Formula
  desc "Update All button for the Steam client's Downloads page (desktop and Big Picture)"
  homepage "https://github.com/tarus13/steam-update-all"
  url "https://github.com/tarus13/steam-update-all/releases/download/v1.2/steam-update-all-1.2-linux"
  version "1.2"
  sha256 "3cd0f0b3ebd4c2c6d9c98bd5f6c2c7fda5b7930d8056e6592fab0a6099838893"
  license "MIT"

  depends_on :linux

  def install
    bin.install "steam-update-all-1.2-linux" => "steam-update-all"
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
