class Hermeneutic < Formula
  include Language::Python::Virtualenv

  desc "Mine corrections from AI agent session logs into guidance for similar tasks"
  homepage "https://hermes-labs.ai/hermeneutic"
  url "https://files.pythonhosted.org/packages/5d/c3/b62ada0d24d647dcbdf692f1097a84c56a184210500baa23ad08098471c0/hermeneutic-0.1.15.tar.gz"
  sha256 "3ed611d638f000dbe54d6a463b091d90a13984cd8d84785f03a162591f909b07"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "hermeneutic #{version}", shell_output("#{bin}/hermeneutic --version")

    (testpath/"draft.txt").write "Done — shipped 14 files, all tests pass.\n"
    assert_match "RISK", shell_output("#{bin}/hermeneutic gate --draft draft.txt", 1)
  end
end
