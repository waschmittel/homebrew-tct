class Tct < Formula
  desc "Terminal Card Tracker - a keyboard-driven TUI Trello clone"
  homepage "https://github.com/waschmittel/tct"
  version "1.12.0"

  on_macos do
    on_arm do
      url "https://github.com/waschmittel/tct/releases/download/v1.12.0/tct-1.12.0-macos-aarch64"
      sha256 "7d15e6802d4cfbf4e83555fe65dcf26df3ba1e6d66412fa3d604d20615695e8f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/waschmittel/tct/releases/download/v1.12.0/tct-1.12.0-linux-amd64"
      sha256 "5e0c09b273fbea77e441b66aee4231c1a823e4692728eed75a3ebbd20e939134"
    end
    on_arm do
      url "https://github.com/waschmittel/tct/releases/download/v1.12.0/tct-1.12.0-linux-arm64"
      sha256 "cf4ed653aa575bda518a0057e56fb4de6fc5b321a75e35c2f277d3385e2886b5"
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
