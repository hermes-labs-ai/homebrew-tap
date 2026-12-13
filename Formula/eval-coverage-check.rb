class EvalCoverageCheck < Formula
  include Language::Python::Virtualenv

  desc "Check evaluation coverage and compare Inspect AI JSON exports"
  homepage "https://github.com/hermes-labs-ai/eval-coverage-check"
  url "https://files.pythonhosted.org/packages/90/3e/168460c46b0921a63f60bdf399c19f13ba66b7a52706acaaf12ab53f480b/eval_coverage_check-0.3.0.tar.gz"
  sha256 "e9114a63ec018d6e64387326f7a3f50543bc2eaa81b303d0c624a1fd874ed160"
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
  end
end
