class Langstate < Formula
  include Language::Python::Virtualenv

  desc "Inspect and verify compressed LLM conversation state"
  homepage "https://hermes-labs.ai/langstate"
  url "https://files.pythonhosted.org/packages/ae/ff/8c2b6e0bfcd675c9c887614b4afd48b42c9398b0bdf83478a62864c8d458/langstate-0.2.5.tar.gz"
  sha256 "4885657a7184bff24263c01019d890a2bd080198962a959cb727b9683748758b"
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
