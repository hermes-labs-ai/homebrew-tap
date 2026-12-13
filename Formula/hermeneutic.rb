class Hermeneutic < Formula
  include Language::Python::Virtualenv

  desc "Mine corrections from AI agent session logs into guidance for similar tasks"
  homepage "https://hermes-labs.ai/hermeneutic"
  url "https://files.pythonhosted.org/packages/d9/cd/6ca9b842b4c7587f4820732ec890d1e50fd276a240b425298a6981038603/hermeneutic-0.1.17.tar.gz"
  sha256 "148fc3763417e826899b6cb60b3509f1a868ac9965bd1a8e688c56078f0b0718"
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
