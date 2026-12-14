require_relative "test_helper"

class TestCsvYaml < Minitest::Test
  include ConverterFile::TestHelpers

  def test_csv_to_yaml
    csv = "name,age\nAlice,30\n"
    result = ConverterFile::Converters::CsvYaml.new.convert(csv)
    data = YAML.safe_load(result)
    assert_equal [{ "name" => "Alice", "age" => "30" }], data
  end

  def test_yaml_to_csv
    yaml = "---\n- name: Alice\n  age: 30\n"
    result = ConverterFile::Converters::YamlCsv.new.convert(yaml)
    lines = result.split("\n")
    assert_equal "name,age", lines[0]
    assert_equal "Alice,30", lines[1]
  end

  def test_yaml_non_array_raises
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::YamlCsv.new.convert("a: 1\n")
    end
  end

  def test_round_trip
    csv = "name,city\nAlice,Paris\n"
    yaml = ConverterFile::Converters::CsvYaml.new.convert(csv)
    back = ConverterFile::Converters::YamlCsv.new.convert(yaml)
    assert_equal csv, back
  end
end
