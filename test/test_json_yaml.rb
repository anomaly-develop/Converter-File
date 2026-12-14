require_relative "test_helper"

class TestJsonYaml < Minitest::Test
  include ConverterFile::TestHelpers

  def test_json_to_yaml
    json = '[{"name":"Alice","age":30}]'
    result = ConverterFile::Converters::JsonYaml.new.convert(json)
    data = YAML.safe_load(result)
    assert_equal [{ "name" => "Alice", "age" => 30 }], data
  end

  def test_yaml_to_json
    yaml = "---\n- name: Alice\n  age: 30\n"
    result = ConverterFile::Converters::YamlJson.new.convert(yaml)
    assert_equal [{ "name" => "Alice", "age" => 30 }], JSON.parse(result)
  end

  def test_invalid_json_raises
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::JsonYaml.new.convert("{not json")
    end
  end

  def test_invalid_yaml_raises
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::YamlJson.new.convert("{{{{")
    end
  end

  def test_round_trip
    json = '{"a":1,"b":[1,2,3]}'
    yaml = ConverterFile::Converters::JsonYaml.new.convert(json)
    back = ConverterFile::Converters::YamlJson.new.convert(yaml)
    assert_equal JSON.parse(json), JSON.parse(back)
  end
end
