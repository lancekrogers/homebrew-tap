class Grew < Formula
  desc "See what grew on your disk since last time"
  homepage "https://github.com/lancekrogers/grew"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/lancekrogers/grew/releases/download/v0.1.0/grew-macos-arm64.tar.gz"
      sha256 "36680d15e5d5b6f95d263e8e517dfad14ad23033fb07c2be53c573121f181b24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lancekrogers/grew/releases/download/v0.1.0/grew-linux-arm64.tar.gz"
      sha256 "5749fc16e46c355f96f70fab178bb8c2c9405cd2acd447e584ce07e9c7f38a37"
    end
    on_intel do
      url "https://github.com/lancekrogers/grew/releases/download/v0.1.0/grew-linux-x86_64.tar.gz"
      sha256 "141664ebefcefff778421d0fbf6c4a2794764c275c133d916aaac883a66dccf2"
    end
  end

  def install
    bin.install "grew"
    prefix.install "licenses"
  end

  test do
    ENV["GREW_DB"] = testpath/"grew.db"
    assert_match "is using", shell_output("#{bin}/grew #{testpath}")
  end
end
