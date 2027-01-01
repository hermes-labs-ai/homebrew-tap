class HermesBlind < Formula
  include Language::Python::Virtualenv

  desc "Recover the first user request from local Codex and Claude Code logs"
  homepage "https://hermes-labs.ai/open-source"
  url "https://files.pythonhosted.org/packages/84/73/23037f3fc4fdfa2f0e778697bbf6e13dc8d28a2d778248a34a590fc5cb65/hermes_blind-0.5.2.tar.gz"
  sha256 "4ca6eb71b525a2a83b45d823b6d14ef8ae111a71149ad2e88eb19730c6540df6"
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
