class CsvQualityGate < Formula
  include Language::Python::Virtualenv

  desc "Fail fast on malformed CSV input"
  homepage "https://github.com/roli-lpci/csv-quality-gate"
  url "https://files.pythonhosted.org/packages/95/cc/e71ceed7fefaeddc116c8eef810a75f36a0512e765bf400e0de1591456ed/csv_quality_gate-0.4.0.tar.gz"
  sha256 "87a00cc6436792590a3134b7add0a4c97f99c92c00f9242273358d179f84c91c"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    (testpath/"clean.csv").write("company\nAnalytical Engines\nCompiler Systems\n")
    assert_match "PASS", shell_output("#{bin}/csv-quality-gate check clean.csv")

    (testpath/"wide.csv").write("order_id,city\n42,Portland, OR\n")
    wide = JSON.parse(shell_output("#{bin}/csv-quality-gate structure wide.csv --json", 2))
    assert_equal "fail", wide.fetch("status")
    assert_equal [2], wide.fetch("issues").first.dig("evidence", "rows")

    (testpath/"quoted.csv").write("order_id,city\n42,\"Portland, OR\"\n")
    quoted = JSON.parse(shell_output("#{bin}/csv-quality-gate structure quoted.csv --json"))
    assert_equal "pass", quoted.fetch("status")
    assert_equal 1, quoted.fetch("rows")
  end
end
