# typed: false
# frozen_string_literal: true

# Homebrew formula for obs-cli
# Install with: brew tap cdavis-code/obs-websocket && brew install obs-cli
class ObsCli < Formula
  desc "CLI tool for controlling OBS Studio via the obs-websocket v5.x protocol"
  homepage "https://github.com/cdavis-code/obs_websocket_workspace"
  version "5.7.2+3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-cli-darwin-arm64"
      sha256 "f7d6b59bd22f612b6f2cff41896b21d1680d3164805c69f9e60639f5f88e0c22"
    else
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-cli-darwin-amd64"
      sha256 "2e8cb278798c121767fe298871abab75c7aa24d138c174f5363bd3fed4985ebb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-cli-linux-arm64"
      sha256 "d8fd8f7a1d00dc005b56e44bd60cb088043142d1c4b0da812937926bfd6b6457"
    else
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-cli-linux-amd64"
      sha256 "e356c0b08657987f448371640d91fe48db79d084125a0acdc514fcce14326324"
    end
  end

  # Development / HEAD install: brew install --head obs-cli
  head "https://github.com/cdavis-code/obs_websocket_workspace.git", branch: "main"

  def install
    bin.install Dir["*"].first => "obs-cli"
  end

  test do
    assert_match "usage", shell_output("#{bin}/obs-cli --help 2>&1 || true")
  end
end
