class RosaBoundary < Formula
  desc "Manage internal ROSA investigation workspaces and sessions"
  homepage "https://github.com/openshift-online/rosa-boundary"
  # Upstream has no versioned releases yet; HEAD-only until they tag.
  head "https://github.com/openshift-online/rosa-boundary.git", branch: "main"

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ENV["CGO_ENABLED"] = "0"
    ENV["GOFLAGS"] = "-mod=readonly"

    ldflags = %W[
      -X github.com/openshift-online/rosa-boundary/internal/cmd.Version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags:), "./cmd/rosa-boundary/"
    generate_completions_from_executable(bin/"rosa-boundary", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rosa-boundary version")
  end
end
