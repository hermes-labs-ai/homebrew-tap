class Langstate < Formula
  include Language::Python::Virtualenv

  desc "Inspect and verify compressed LLM conversation state"
  homepage "https://hermes-labs.ai/langstate"
  url "https://files.pythonhosted.org/packages/ee/cc/a9a1b9cbe6bfbe1784dd70155a5443c3d0808f4d763b02af784bd4ace671/langstate-0.2.7.tar.gz"
  sha256 "25ec101bc369fdc3222569265c74b4d100a9e24e9541b01509330cb116102f4c"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "langstate #{version}", shell_output("#{bin}/langstate --version")
    assert_match "token_reduction", shell_output("#{bin}/langstate demo")
  end
end
