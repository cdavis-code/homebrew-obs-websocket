# typed: false
# frozen_string_literal: true

# Homebrew formula for obs-mcp
# Install with: brew tap cdavis-code/obs-websocket && brew install obs-mcp
class ObsMcp < Formula
  desc "MCP server for controlling OBS Studio via the obs-websocket v5.x protocol"
  homepage "https://github.com/cdavis-code/obs_websocket_workspace"
  version "5.7.0+8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-mcp-darwin-arm64"
      sha256 "965fea4113606420e212d0409950a674254c373b9b52a117397f782ce47d3f8e"
    else
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-mcp-darwin-amd64"
      sha256 "4dc3f3ba0a04b133edb15138f4a00f79d26205dea0df94009f3139deaf3afd58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-mcp-linux-arm64"
      sha256 "04d55b74f0e7e63b844d2a524a07227fe32d6f5f5b41af6233e478078dbc490c"
    else
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-mcp-linux-amd64"
      sha256 "8c5de8a60ed71b0d74a4b40f416368ac51b1ab1e73e2abcbd8f1b794df592a84"
    end
  end

  # Development / HEAD install: brew install --head obs-mcp
  head "https://github.com/cdavis-code/obs_websocket_workspace.git", branch: "main"

  def install
    bin.install Dir["*"].first => "obs-mcp"
  end

  test do
    assert_match "usage", shell_output("#{bin}/obs-mcp --help 2>&1 || true")
  end
end
