class DavidcelekliMcp < Formula
  desc "MCP server, CLI and SDK for davidcelekli.com: profile, RevOps wiki and skills"
  homepage "https://davidcelekli.com/mcp"
  url "https://github.com/davidcelekli/davidcelekli-mcp/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "91704036ae492b69b1b2fd35bfbfe914dcb53f1f991ce14160e473c10f5ca332"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "index.mjs", "package.json", "bin"
    (bin/"davidcelekli-mcp").write_env_script libexec/"bin/cli.mjs", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/davidcelekli-mcp --version")
    assert_match "usage", shell_output("#{bin}/davidcelekli-mcp nonsense 2>&1", 2)
  end
end
