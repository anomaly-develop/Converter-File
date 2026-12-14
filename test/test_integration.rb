require_relative "test_helper"

class TestIntegration < Minitest::Test
  include ConverterFile::TestHelpers

  EXAMPLES = File.expand_path("../examples", __dir__)

  def test_convert_example_json_to_yaml_via_cli
    tmp_dir do |dir|
      input = File.join(EXAMPLES, "sample.json")
      output = File.join(dir, "sample.yaml")

      code, out, err = run_cli(["convert", input, output])
      assert_equal 0, code, err
      assert_includes out, "Converted"

      data = YAML.safe_load(File.read(output))
      assert_kind_of Array, data
      assert_equal 3, data.length
      assert data.first.key?("name")
    end
  end

  def test_convert_example_json_to_csv_via_cli
    tmp_dir do |dir|
      input = File.join(EXAMPLES, "sample.json")
      output = File.join(dir, "sample.csv")

      code, _, err = run_cli(["convert", input, output])
      assert_equal 0, code, err

      lines = File.read(output).split("\n")
      assert_equal "name,age,city", lines[0]
      assert_equal 4, lines.length
    end
  end

  def test_convert_example_markdown_to_html_via_cli
    tmp_dir do |dir|
      input = File.join(EXAMPLES, "sample.md")
      output = File.join(dir, "sample.html")

      code, _, err = run_cli(["convert", input, output])
      assert_equal 0, code, err

      html = File.read(output)
      assert_includes html, "<h1>"
      assert_includes html, "<ul>"
      assert_includes html, "<strong>"
    end
  end

  def test_full_round_trip_json_yaml_json
    tmp_dir do |dir|
      input = File.join(EXAMPLES, "sample.json")
      yaml_path = File.join(dir, "step1.yaml")
      json_path = File.join(dir, "step2.json")

      assert_equal 0, run_cli(["convert", input, yaml_path]).first
      assert_equal 0, run_cli(["convert", yaml_path, json_path, "--force"]).first

      original = JSON.parse(File.read(input))
      round = JSON.parse(File.read(json_path))
      assert_equal original, round
    end
  end
end
