class Langstate < Formula
  include Language::Python::Virtualenv

  desc "Inspect and verify compressed LLM conversation state"
  homepage "https://hermes-labs.ai/langstate"
  url "https://files.pythonhosted.org/packages/3e/1e/30aea617478ebce90aa75a0c6c3f533ca8d1d70d40b6cf7fbb93f2326679/langstate-0.2.6.tar.gz"
  sha256 "423c0a97c37547beae27bada412efb565f6b0683c16607b14d771867d5247a7a"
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
