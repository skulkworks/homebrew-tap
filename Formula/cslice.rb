class Cslice < Formula
  desc "ChronoSlice time tracking, reports and invoices from the command-line"
  homepage "https://chronoslice.app/docs/using-chronoslice/command-line"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://updates.skulkworks.dev/chronoslice/cslice/0.1.0/cslice-0.1.0-macos-universal.tar.gz"
      sha256 "158e3caeec7679490956a8d627ce73111d79f327705a7c6200489bbf60518b27"
    end
    on_intel do
      url "https://updates.skulkworks.dev/chronoslice/cslice/0.1.0/cslice-0.1.0-macos-universal.tar.gz"
      sha256 "158e3caeec7679490956a8d627ce73111d79f327705a7c6200489bbf60518b27"
    end
  end

  on_linux do
    on_intel do
      url "https://updates.skulkworks.dev/chronoslice/cslice/0.1.0/cslice-0.1.0-linux-x86_64.tar.gz"
      sha256 "79b2a49a9398cf3b1f935b6e4a3d99b0e069fb4b93381f3c3a36c347ed2e159b"
    end
    on_arm do
      url "https://updates.skulkworks.dev/chronoslice/cslice/0.1.0/cslice-0.1.0-linux-arm64.tar.gz"
      sha256 "0873c6c390d9170e0a830be4fd38ea728c1c55e0fc6cbf2f67b95c5d26515927"
    end
  end

  def install
    bin.install "cslice"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cslice --version")
  end
end
