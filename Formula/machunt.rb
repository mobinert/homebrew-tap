class Machunt < Formula
  desc "Local macOS security scanner with readable change reports"
  homepage "https://mobinert.github.io/machunt/"
  url "https://github.com/mobinert/machunt/releases/download/v3.0.0-rc.2/machunt-3.0.0-rc.2.tar.gz"
  version "3.0.0-rc.2"
  sha256 "5168ac1832f99c581fb8c776db6a4a3e8850efc919c74ba92826332a384f1735"
  license "MIT"

  depends_on macos: :sequoia
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", *std_swift_args, "--product", "machunt"
    bin.install ".build/release/machunt"
  end

  test do
    assert_equal "machunt v#{version}", shell_output("#{bin}/machunt --version").strip
    system bin/"machunt", "demo", "--output", testpath/"sample"
    sample = JSON.parse((testpath/"sample/report.json").read)
    assert_equal true, sample.fetch("isSample")
    assert_equal 1, sample.fetch("findings").size
    finding = sample.fetch("findings").first
    assert_equal "DEMO-SHELF", finding.dig("evidence", "oldTeam")
    assert_equal "DEMO-IMPORT", finding.dig("evidence", "newTeam")
    assert_match "Compare this item", (testpath/"sample/report.html").read
    assert_match "A login helper now opens a different program", (testpath/"sample/report.txt").read
  end
end
