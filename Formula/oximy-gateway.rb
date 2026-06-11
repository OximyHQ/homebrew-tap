class OximyGateway < Formula
  desc "Unified, open-source LLM + MCP gateway — one binary, dashboard, agent-first"
  homepage "https://github.com/OximyHQ/gateway"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OximyHQ/gateway/releases/download/v0.1.0/oximy-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "a86ce5ea99ff8bef24cfb5ae35407e9a53a3b3e634eb8b5c8544b2065d70aeee"
    end
    # Intel macOS is not built for v0.1.0 (macos-13 runners retiring).
    # Use `cargo install --git https://github.com/OximyHQ/gateway oximy-gateway`.
  end

  on_linux do
    on_arm do
      url "https://github.com/OximyHQ/gateway/releases/download/v0.1.0/oximy-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f49048332f6b3d2d6ae2f8d32eb006b2f6055ed1ddecbba79febe46784b2eaf"
    end
    on_intel do
      url "https://github.com/OximyHQ/gateway/releases/download/v0.1.0/oximy-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0c21bccd5b341d8685dc7b1f6fc80aa52004c84cdd140f83d1c8202c2ef0381"
    end
  end

  def install
    bin.install "oximy-gateway"
  end

  test do
    assert_match "oximy-gateway #{version}", shell_output("#{bin}/oximy-gateway version")
  end
end
