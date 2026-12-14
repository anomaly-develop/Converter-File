require_relative "test_helper"

class TestJsonCsv < Minitest::Test
  include ConverterFile::TestHelpers

  def test_json_to_csv
    json = '[{"name":"Alice","age":30},{"name":"Bob","age":25}]'
    result = ConverterFile::Converters::JsonCsv.new.convert(json)
    lines = result.split("\n")
    assert_equal "name,age", lines[0]
    assert_equal "Alice,30", lines[1]
    assert_equal "Bob,25", lines[2]
  end

  def test_csv_to_json
    csv = "name,age\nAlice,30\nBob,25\n"
    result = ConverterFile::Converters::CsvJson.new.convert(csv)
    assert_equal [
      { "name" => "Alice", "age" => "30" },
      { "name" => "Bob", "age" => "25" }
    ], JSON.parse(result)
  end

  def test_json_to_csv_with_nested_values
    json = '[{"name":"Alice","tags":["a","b"]}]'
    result = ConverterFile::Converters::JsonCsv.new.convert(json)
    assert_includes result, '"[""a"",""b""]"'
  end

  def test_non_array_json_raises
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::JsonCsv.new.convert('{"a":1}')
    end
  end

  def test_custom_delimiter
    json = '[{"name":"Alice","age":30}]'
    result = ConverterFile::Converters::JsonCsv.new.convert(json, delimiter: ";")
    assert_equal "name;age\nAlice;30\n", result
  end

  def test_no_header_option
    csv = "Alice,30\nBob,25\n"
    result = ConverterFile::Converters::CsvJson.new.convert(csv, header: false)
    data = JSON.parse(result)
    assert_equal [
      { "col1" => "Alice", "col2" => "30" },
      { "col1" => "Bob", "col2" => "25" }
    ], data
  end

  def test_round_trip
    json = '[{"name":"Alice","age":30}]'
    csv = ConverterFile::Converters::JsonCsv.new.convert(json)
    back = ConverterFile::Converters::CsvJson.new.convert(csv)
    assert_equal [{ "name" => "Alice", "age" => "30" }], JSON.parse(back)
  end
end
