class HermesBlind < Formula
  include Language::Python::Virtualenv

  desc "Recover the first user request from local Codex and Claude Code logs"
  homepage "https://hermes-labs.ai/open-source"
  url "https://files.pythonhosted.org/packages/d7/20/64eab7ef865182195f971b38f5bd6f1a9c44475f79fad1bbfcda8949122d/hermes_blind-0.4.2.tar.gz"
  sha256 "a08ea60f555ead282080d8cf21de62f95dc5c60fc36c239da616e9a592a34768"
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
