# typed: false
# frozen_string_literal: true

# Homebrew formula for obs-mcp
# Install with: brew tap cdavis-code/obs-websocket && brew install obs-mcp
class ObsMcp < Formula
  desc "MCP server for controlling OBS Studio via the obs-websocket v5.x protocol"
  homepage "https://github.com/cdavis-code/obs_websocket_workspace"
  version "5.7.2+3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-mcp-darwin-arm64"
      sha256 "f29657108a5634fe859b2768ee4aaf6a6655138228ca24e12a556f25c0cad12f"
    else
      url "https://github.com/cdavis-code/obs_websocket_workspace/releases/download/v#{version}/obs-mcp-darwin-amd64"
      sha256 "cf42b24fa10e5f393119d3dbb2ccb8558511ab8df3acd8dad8b10a95ae488b06"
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
