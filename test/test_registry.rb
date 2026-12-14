require_relative "test_helper"

class TestRegistry < Minitest::Test
  include ConverterFile::TestHelpers

  def test_lookup_known_pair
    converter = ConverterFile::Registry.lookup(from: "json", to: "yaml")
    assert_equal ConverterFile::Converters::JsonYaml, converter
  end

  def test_lookup_unknown_pair_raises
    assert_raises(ConverterFile::UnsupportedConversion) do
      ConverterFile::Registry.lookup(from: "md", to: "csv")
    end
  end

  def test_supported_pairs_includes_core_conversions
    pairs = ConverterFile::Registry.supported_pairs
    assert_includes pairs, %w[json yaml]
    assert_includes pairs, %w[yaml json]
    assert_includes pairs, %w[json csv]
    assert_includes pairs, %w[csv json]
    assert_includes pairs, %w[csv yaml]
    assert_includes pairs, %w[yaml csv]
    assert_includes pairs, %w[md html]
    assert_includes pairs, %w[text text]
    assert_includes pairs, %w[json b64]
    assert_includes pairs, %w[b64 json]
  end

  def test_parse_ext
    assert_equal "json", ConverterFile::Converters::Base.parse_ext("a/b/c.json")
    assert_equal "yaml", ConverterFile::Converters::Base.parse_ext("x.YAML")
    assert_equal "yaml", ConverterFile::Converters::Base.parse_ext("x.yml")
    assert_equal "md", ConverterFile::Converters::Base.parse_ext("x.markdown")
    assert_equal "b64", ConverterFile::Converters::Base.parse_ext("x.base64")
    assert_equal "text", ConverterFile::Converters::Base.parse_ext("x.txt")
    assert_equal "text", ConverterFile::Converters::Base.parse_ext("noext")
  end
end
