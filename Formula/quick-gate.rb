class QuickGate < Formula
  desc "Deterministic JavaScript and TypeScript CI quality gate"
  homepage "https://github.com/hermes-labs-ai/kwik-e-gate"
  url "https://registry.npmjs.org/quick-gate/-/quick-gate-0.4.0.tgz"
  sha256 "b9d421abd1d038fb81af0f950d0bbdacca7287edc10fd7fdb345102bcf3d2715"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "quick-gate #{version}", shell_output("#{bin}/quick-gate --version")

    (testpath/"failures.json").write <<~JSON
      {
        "version": "1.0.0", "run_id": "brew", "mode": "quick", "status": "fail",
        "timestamp": "2026-12-13T00:00:00Z",
        "gates": [{"name": "lint", "status": "fail"}],
        "findings": [{
          "id": "lint-1", "gate": "lint", "files": ["app.js"], "severity": "medium",
          "summary": "Unused variable", "actual": 1, "threshold": 0, "status": "fail"
        }]
      }
    JSON
    result = JSON.parse(shell_output("#{bin}/quick-gate summarize --input failures.json"))
    brief = JSON.parse(File.read(result.fetch("briefJsonPath")))
    assert_equal "fail", brief.fetch("status")
    action = brief.fetch("priority_actions").fetch(0)
    assert_equal "lint-1", action.fetch("finding_id")
    assert_equal ["app.js"], action.fetch("target_files")
  end
end
