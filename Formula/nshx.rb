class Nshx < Formula
  desc "Native UI built by agents, on demand"
  homepage "https://github.com/cleg/nshx"
  url "https://github.com/cleg/nshx/releases/download/v0.1.0/nshx-0.1.0-macos-arm64.tar.gz"
  sha256 "77bfa1c2a4df896fb480d69f5dc4d8d24faed63d1c52f7c9180d82926d3088bb"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "nshx"
    pkgshare.install "examples", "skills"
  end

  test do
    assert_equal "nshx #{version}\n", shell_output("#{bin}/nshx --version")
    assert_path_exists pkgshare/"examples/counter.tsx"
    assert_path_exists pkgshare/"skills/nshx/SKILL.md"
  end
end
