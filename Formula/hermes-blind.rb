class HermesBlind < Formula
  include Language::Python::Virtualenv

  desc "Recover the first user request from local Codex and Claude Code logs"
  homepage "https://hermes-labs.ai/open-source"
  url "https://files.pythonhosted.org/packages/54/c7/83fa856a6b3c337a5f981b95cb4d1a7e0de7de87989b735904f1a2fa6753/hermes_blind-0.5.0.tar.gz"
  sha256 "624d4825da93481ec70c7be9b1e6393e8b1181d3bc3d35715c61e6668637ecfe"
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
