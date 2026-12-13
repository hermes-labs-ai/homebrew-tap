class HermesBlind < Formula
  include Language::Python::Virtualenv

  desc "Deterministic prompt and session recovery scaffolds for coding agents"
  homepage "https://hermes-labs.ai/open-source"
  url "https://files.pythonhosted.org/packages/65/c2/e6aa9288dde1a240858f95bbdae20dd386e1a1ba9e8352bbd5fd4812d04d/hermes_blind-0.4.1.tar.gz"
  sha256 "5092a3d133377f021657b3041643b23d478046677d75a5fa76e205151d66b309"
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
