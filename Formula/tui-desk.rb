class TuiDesk < Formula
  desc "Desktop for your terminal: windows, taskbar, Start menu, themes"
  homepage "https://github.com/gak4u/tui-desk"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gak4u/tui-desk/releases/download/v0.7.0/desk-darwin-arm64"
      sha256 "2a72ca9321e0f653a11682819bcfd088bd1513cfc20559d5d7f081f013089813"
    end
    on_intel do
      url "https://github.com/gak4u/tui-desk/releases/download/v0.7.0/desk-darwin-amd64"
      sha256 "5b1e8cd3430ff5dc0bd35d194cd8e6f2abc74b3d2d36a1576eb1fc90c9d953ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gak4u/tui-desk/releases/download/v0.7.0/desk-linux-arm64"
      sha256 "86eb51956d3daf8b912ab95432537b421d1e8284ce93a74193d0fb44a85138b5"
    end
    on_intel do
      url "https://github.com/gak4u/tui-desk/releases/download/v0.7.0/desk-linux-amd64"
      sha256 "e54b1c1d9deb617cb836452d984bb37aba4d9ef9e258ab90f87ac5923deffabf"
    end
  end

  conflicts_with "desk", because: "both install a `desk` command"

  def install
    bin.install Dir["desk-*"].first => "desk"
  end

  def caveats
    <<~EOS
      Run `desk` in your terminal. Ghostty, kitty and WezTerm show its icons as they are;
      in other terminals use a Nerd Font, or Plain icons in Personalize.

      The Start menu opens these apps when they are installed:
        brew install yazi micro btop mc chawan
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desk version")
  end
end
