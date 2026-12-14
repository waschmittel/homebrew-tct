class Tct < Formula
  desc "Terminal Card Tracker - a keyboard-driven TUI Trello clone"
  homepage "https://github.com/waschmittel/tct"
  version "1.13.0"

  on_macos do
    on_arm do
      url "https://github.com/waschmittel/tct/releases/download/v1.13.0/tct-1.13.0-macos-aarch64"
      sha256 "d563965b469c93e3c0fe921d627158a0a8a972c473791d4d0ed111c8a57606b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/waschmittel/tct/releases/download/v1.13.0/tct-1.13.0-linux-amd64"
      sha256 "3673a21cb2e97b742260e9a35d37def6f9eb153054db0c685a4cfb8644fb51be"
    end
    on_arm do
      url "https://github.com/waschmittel/tct/releases/download/v1.13.0/tct-1.13.0-linux-arm64"
      sha256 "f8804fbcfb85d85c2baaf29ffbd3c8517261186d42067c4913a1be3453e3eff4"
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
