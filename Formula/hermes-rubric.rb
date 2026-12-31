class HermesRubric < Formula
  include Language::Python::Virtualenv

  desc "Evidence-first structured scoring of AI artifacts with LLM-as-judge backends"
  homepage "https://hermes-labs.ai/hermes-rubric"
  url "https://files.pythonhosted.org/packages/d6/db/9aedde1afe7c6eb3b13487d9a1e99e57b6b4f3834013388f44983a5778ce/hermes_rubric-1.3.3.tar.gz"
  sha256 "bc24e10037631c09172cb5739e02952232d48508d748401c05b618b86ad36c2f"
  license "Apache-2.0"

  depends_on "libyaml"
  depends_on "python@3.13"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "hermes-rubric #{version}\n", shell_output("#{bin}/hermes-rubric --version")
    assert_match "--out", shell_output("#{bin}/hermes-rubric render --help")
  end
end
