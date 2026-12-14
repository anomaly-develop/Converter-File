require_relative "test_helper"

class TestTextTransforms < Minitest::Test
  include ConverterFile::TestHelpers

  # --- Encoding ---

  def test_encode_to_utf16le
    result = ConverterFile::Converters::EncodingConverter.new.convert(
      "hi", to_encoding: "UTF-16LE"
    )
    assert_equal Encoding::UTF_16LE, result.encoding
    assert_equal "hi".encode("UTF-16LE"), result
  end

  def test_encode_requires_target
    assert_raises(ConverterFile::UsageError) do
      ConverterFile::Converters::EncodingConverter.new.convert("hi")
    end
  end

  def test_unknown_encoding_raises
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::EncodingConverter.new.convert(
        "hi", to_encoding: "NO-SUCH-ENC"
      )
    end
  end

  def test_invalid_source_bytes_raise
    bad = "\xFF\xFE".dup.force_encoding(Encoding::ASCII_8BIT)
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::EncodingConverter.new.convert(
        bad, from_encoding: "UTF-8", to_encoding: "UTF-8"
      )
    end
  end

  def test_from_encoding_alias
    utf8 = "héllo".encode("UTF-8")
    latin = utf8.encode("ISO-8859-1")
    result = ConverterFile::Converters::EncodingConverter.new.convert(
      latin, from_encoding: "ISO-8859-1", to_encoding: "UTF-8"
    )
    assert_equal utf8, result
  end
end
