# Repackages mobile-next's official mobilecli release binaries; we never host
# or rebuild them. The version is pinned to one simsquad has been tested
# against: bump it deliberately (both urls + both sha256 values).
class Mobilecli < Formula
  desc "Automation CLI for iOS and Android devices, simulators and emulators"
  homepage "https://github.com/mobile-next/mobilecli"
  license "FSL-1.1-ALv2"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/mobile-next/mobilecli/releases/download/1.0.27/mobilecli-1.0.27-macos-arm64.zip"
      sha256 "07a5d6d6f1d6ce193fcce0a39150ad3a4ebb7c46c9a61799b928e25768d011d4"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilecli/releases/download/1.0.27/mobilecli-1.0.27-macos-amd64.zip"
      sha256 "dab28c659270744f26f191316b0360db9a7a4018cf65ecfd9b1dd12584b56007"
    end
  end

  def install
    bin.install "mobilecli"
  end

  test do
    assert_match "mobilecli version #{version}", shell_output("#{bin}/mobilecli --version")
  end
end
