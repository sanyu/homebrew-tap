class Roost < Formula
  desc "Non-custodial CLI for concentrated-liquidity positions on multiple DEXes"
  homepage "https://github.com/sanyu/roost-cli"
  url "https://github.com/sanyu/roost-cli/releases/download/v4.3.1/roost-darwin-arm64"
  sha256 "45b5866ede21055d9f0b36ef7e1da59e37c2b13dc50bc7f581279f95311aa57b"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["roost-*"].first => "roost"
  end

  test do
    assert_match "roost", shell_output("#{bin}/roost --help")
  end
end
