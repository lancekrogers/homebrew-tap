class Grew < Formula
  desc "See what grew on your disk since last time"
  homepage "https://github.com/lancekrogers/grew"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/lancekrogers/grew/releases/download/v0.2.0/grew-macos-arm64.tar.gz"
      sha256 "6efb8b7c6f6a0d3e8fcd3c5c611dc6ee262fca81900193060438de571dc7e7d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lancekrogers/grew/releases/download/v0.2.0/grew-linux-arm64.tar.gz"
      sha256 "08955cf39298d8d676f4fd987382a5d13d74ab2846b5535d8b57898348210340"
    end
    on_intel do
      url "https://github.com/lancekrogers/grew/releases/download/v0.2.0/grew-linux-x86_64.tar.gz"
      sha256 "2dd8cf5e42a1a7ac57865260133a5d180e8699e6d7dbcb501213039ee735b666"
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
