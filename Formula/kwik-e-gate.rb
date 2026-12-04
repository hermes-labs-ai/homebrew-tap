class KwikEGate < Formula
  include Language::Python::Virtualenv

  desc "Run repository checks and verify receipts against the checked inputs"
  homepage "https://github.com/hermes-labs-ai/kwik-e-gate"
  url "https://files.pythonhosted.org/packages/2a/6d/ab61782dce96cb01ea68d8bfcee0f59f1d43045482c846884a598be4ca66/kwik_e_gate-0.4.0.tar.gz"
  sha256 "d09926915a0561a75cc313958dc7b7b4ee8a7c5bd3e446b291fbcdca9c394c54"
  license "Apache-2.0"

  depends_on "python@3.13"
  uses_from_macos "git"

  def install
    virtualenv_install_with_resources
  end

  test do
    ENV.prepend_path "PATH", formula_opt_libexec("python@3.13")/"bin"
    assert_match version.to_s, shell_output("#{bin}/kwik-e-gate --version")

    system "git", "init", "-q"
    (testpath/"requirements.txt").write ""
    (testpath/"app.py").write "answer = 42\n"
    system bin/"kwik-e-gate", "init"
    system bin/"kwik-e-gate", "run", "--mode", "fast"
    assert_match '"status": "PASS"', shell_output("#{bin}/kwik-e-gate verify")

    File.write(testpath/"app.py", "answer = 43\n")
    assert_match "stale", shell_output("#{bin}/kwik-e-gate verify", 1)
  end
end
