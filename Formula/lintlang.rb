class Lintlang < Formula
  include Language::Python::Virtualenv

  desc "Static linter for AI agent configs, tool descriptions, and system prompts"
  homepage "https://lintlang.ai/"
  url "https://files.pythonhosted.org/packages/23/77/dd65c5e7049d2156a92924a5cb4ce45656218dc706d172594ce30bdb9d6d/lintlang-1.0.0.tar.gz"
  sha256 "2d0850dc9c1b41b63c0dad5dfafcb504cd0ee93624812bb922890c285716caa1"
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
