class Lintlang < Formula
  include Language::Python::Virtualenv

  desc "Static linter for AI agent configs, tool descriptions, and system prompts"
  homepage "https://lintlang.ai/"
  url "https://files.pythonhosted.org/packages/71/eb/4057b0004315845896e73345ff400cf78750e95f9f7c633af95fce3a4474/lintlang-1.0.1.tar.gz"
  sha256 "223f747eaf88563cd19013586258561b1425021ef65f3b68576261f1283234cb"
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
    cli = (bin/"lintlang").to_s.shellescape
    assert_match "lintlang #{version}", shell_output("#{cli} --version")

    tools = testpath/"tools.json"
    tools.write <<~JSON
      {"tools": [{"name": "run", "description": "Does stuff."}]}
    JSON
    output = shell_output("#{cli} scan #{tools.to_s.shellescape} --fail-on fail", 1)
    assert_match "H1.2", output
  end
end
