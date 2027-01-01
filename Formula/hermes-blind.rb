class HermesBlind < Formula
  include Language::Python::Virtualenv

  desc "Recover the first user request from local Codex and Claude Code logs"
  homepage "https://hermes-labs.ai/open-source"
  url "https://files.pythonhosted.org/packages/c4/1b/05f936bc5314732ce805878b33002c867a0c3b04763d159c5c570f970fff/hermes_blind-0.5.1.tar.gz"
  sha256 "ba6e7bb0cffabd9aa59734273763aa8fc0d75dfc3b44fcf931f40dfe14209aaa"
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
