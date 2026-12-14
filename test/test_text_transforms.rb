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

  # --- Line endings ---

  def test_to_lf
    result = ConverterFile::Converters::LineEndings.new.convert(
      "a\r\nb\rc\n", to_eol: "lf"
    )
    assert_equal "a\nb\nc\n", result
  end

  def test_to_crlf
    result = ConverterFile::Converters::LineEndings.new.convert(
      "a\nb\n", to_eol: "crlf"
    )
    assert_equal "a\r\nb\r\n", result
  end

  def test_to_cr
    result = ConverterFile::Converters::LineEndings.new.convert(
      "a\nb\n", to_eol: "cr"
    )
    assert_equal "a\rb\r", result
  end

  def test_invalid_eol_target
    assert_raises(ConverterFile::UsageError) do
      ConverterFile::Converters::LineEndings.new.convert("a\n", to_eol: "lfcr")
    end
  end

  # --- Combined text transform ---

  def test_text_transform_requires_option
    assert_raises(ConverterFile::UsageError) do
      ConverterFile::Converters::TextTransform.new.convert("a\n")
    end
  end

  def test_text_transform_eol_then_encoding
    result = ConverterFile::Converters::TextTransform.new.convert(
      "a\r\nb\r\n", to_eol: "lf", to_encoding: "UTF-16LE"
    )
    assert_equal "a\nb\n".encode("UTF-16LE"), result
  end

  # --- Base64 ---

  def test_base64_encode
    result = ConverterFile::Converters::Base64Encode.new.convert("hello")
    assert_equal "aGVsbG8=", result
  end

  def test_base64_decode
    result = ConverterFile::Converters::Base64Decode.new.convert("aGVsbG8=")
    assert_equal "hello", result
  end

  def test_base64_invalid_raises
    assert_raises(ConverterFile::InvalidData) do
      ConverterFile::Converters::Base64Decode.new.convert("!!!not-base64!!!")
    end
  end
end
