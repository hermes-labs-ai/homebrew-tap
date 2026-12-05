class HermesBlind < Formula
  include Language::Python::Virtualenv

  desc "Deterministic prompt and session recovery scaffolds for coding agents"
  homepage "https://hermes-labs.ai/open-source"
  url "https://files.pythonhosted.org/packages/83/ee/14a2b04c9b0688161b659a846d608d4c37b4203609fcde3940b925afe56f/hermes_blind-0.4.0.tar.gz"
  sha256 "dbdf8e340dc8d655c94b3f3fc948f62e29bc93c0d3d1375fb178836eaa3851ae"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "hermes-blind #{version}", shell_output("#{bin}/hermes-blind --version")

    result = shell_output("#{bin}/hermes-blind demo")
    assert_match "bundled synthetic session", result
    assert_match 'stated_goal: "Ship the sample installer and verify it from a clean environment"', result
    assert_match "Verify that it leaves the existing configuration files intact.", result
    refute_match "compare the two build logs", result
  end
end
