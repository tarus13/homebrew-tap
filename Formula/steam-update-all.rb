class SteamUpdateAll < Formula
  desc "Update All button for the Steam client's Downloads page (desktop and Big Picture)"
  homepage "https://github.com/tarus13/steam-update-all"
  url "https://github.com/tarus13/steam-update-all/releases/download/v1.1/steam-update-all-1.1-linux"
  version "1.1"
  sha256 "9eba56351e0b56605ba06b9956f26df7ac4af4cc9a7e93f429a74f380dec3d7a"
  license "MIT"

  depends_on :linux

  def install
    bin.install "steam-update-all-1.1-linux" => "steam-update-all"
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
