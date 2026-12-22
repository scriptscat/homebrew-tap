class Sctl < Formula
  desc "ScriptCat local control tool: bridge daemon, MCP server and script CLI"
  homepage "https://github.com/scriptscat/sctl"
  url "https://github.com/scriptscat/sctl/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "6de97cc516fed382bf5a3c885b33c0e5f1ff52b4f313412e6c5bc2817d7e26c6"
  license "GPL-3.0-only"
  head "https://github.com/scriptscat/sctl.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -X github.com/scriptscat/sctl/internal/cli.Version=#{version}
      -X github.com/scriptscat/sctl/internal/cli.BuildDate=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/sctl"

    generate_completions_from_executable(bin/"sctl", "completion")
  end

  test do
    assert_match "sctl #{version}", shell_output("#{bin}/sctl version")
  end
end
