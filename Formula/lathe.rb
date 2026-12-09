class Lathe < Formula
  desc "Generate agent-friendly Cobra CLIs from API specs"
  homepage "https://github.com/lathe-cli/lathe"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lathe-cli/lathe/releases/download/v#{version}/lathe_#{version}_darwin_arm64.tar.gz"
      sha256 "e3b708ee158de4fc13b90a5ca26a7672a2ac5c5203d15bc12cbded70e698fb38"
    else
      url "https://github.com/lathe-cli/lathe/releases/download/v#{version}/lathe_#{version}_darwin_amd64.tar.gz"
      sha256 "3c0f11c759c35173ebbc586c3cae3a2da418fc7a92e3553555682b5950169b38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lathe-cli/lathe/releases/download/v#{version}/lathe_#{version}_linux_arm64.tar.gz"
      sha256 "73e53e82cad59e0a8df5abe4b01dc6109cb5b71eb0d08467343c18715e537ffd"
    else
      url "https://github.com/lathe-cli/lathe/releases/download/v#{version}/lathe_#{version}_linux_amd64.tar.gz"
      sha256 "7b2549e280775a0ef77283f88fcd8b1384bf811746f96d40e7de69569ea757de"
    end
  end

  def install
    bin.install "lathe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lathe version")
  end
end
