class EvalCoverageCheck < Formula
  include Language::Python::Virtualenv

  desc "Check evaluation coverage and compare Inspect AI JSON exports"
  homepage "https://github.com/hermes-labs-ai/eval-coverage-check"
  url "https://files.pythonhosted.org/packages/1b/ef/120d37a3dee376c589db2cd3cd7dba836a2c19ab2cacb5386d5c3b21f4eb/eval_coverage_check-0.4.1.tar.gz"
  sha256 "4c59cecdf387733ba429c0e1fb8dbbc8206d30942386d1e740894cf4b7b35720"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/eval-coverage-check --version").strip
    plan = [{ id: "a", epoch: 1 }, { id: "b", epoch: 1 }]
    (testpath/"plan.json").write plan.to_json
    { "before" => %w[C I], "after" => %w[I C] }.each do |run, labels|
      samples = plan.zip(labels).map { |entry, label| entry.merge(scores: { grade: { value: label } }) }
      log = {
        version: 2,
        status:  "success",
        samples:,
        eval:    { run_id: run, eval_id: run, scorers: [{ name: "grade" }], packages: { inspect_ai: "0.3.297" } },
        results: { total_samples: 2, completed_samples: 2 },
      }
      (testpath/"#{run}.json").write log.to_json
    end

    command = "#{bin}/eval-coverage-check pair before.json after.json plan.json grade"
    report = JSON.parse(shell_output(command))
    assert_equal "complete", report.fetch("status")
    assert_equal 1, report.fetch("ci")
    assert_equal 1, report.fetch("ic")
    assert_equal report, JSON.parse(shell_output("#{command} --fail-on-regression", 3))
    note = shell_output("#{command} --markdown --fail-on-regression", 3)
    assert_match "2 of 2 planned cases comparable", note
    assert_match "https://hermes-labs-ai.github.io/eval-coverage-check/#pair=%7B%22ci%22%3A1%2C%22ic%22%3A1%7D", note
    refute_match "before.json", note
  end
end
