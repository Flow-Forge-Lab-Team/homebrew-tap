class SkillsManager < Formula
  desc "Local-first CLI for managing AI coding-tool skills across selected targets"
  homepage "https://github.com/Flow-Forge-Lab-Team/skills-manager"
  url "https://github.com/Flow-Forge-Lab-Team/skills-manager/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "98683d1e25f9b15db334d68add006fc2bf0333e4b4a9a31f524c04a91c95c961"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X github.com/Flow-Forge-Lab-Team/skills-manager/internal/cli.Version=#{version}"), "./cmd/skills-manager"
  end

  test do
    assert_match "skills-manager #{version}", shell_output("#{bin}/skills-manager --version")
  end
end
