class Tct < Formula
  desc "Terminal Card Tracker - a keyboard-driven TUI Trello clone"
  homepage "https://github.com/waschmittel/tct"
  version "1.13.1"

  on_macos do
    on_arm do
      url "https://github.com/waschmittel/tct/releases/download/v1.13.1/tct-1.13.1-macos-aarch64"
      sha256 "9f622dc99967a499c31f19600e1a0d806b98f433ece74854a6add3c546398342"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/waschmittel/tct/releases/download/v1.13.1/tct-1.13.1-linux-amd64"
      sha256 "c76bebd40af73bcd272643e2b83f0dc1d4a2a0d56256ede4a1001506cd0f0ae4"
    end
    on_arm do
      url "https://github.com/waschmittel/tct/releases/download/v1.13.1/tct-1.13.1-linux-arm64"
      sha256 "a8bde3b809d7637acaf3b4fa10fa7f453791f48e2689e08ba2cc7d05447ef104"
    end
  end

  def install
    bin.install Dir["tct-*"].first => "tct"
  end

  test do
    assert_predicate bin/"tct", :executable?
    system bin/"tct", "--help"
  end
end
