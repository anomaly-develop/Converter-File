require_relative "test_helper"

class TestMarkdownHtml < Minitest::Test
  include ConverterFile::TestHelpers

  def test_headings
    md = "# Title\n\n## Subtitle\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<h1>Title</h1>"
    assert_includes html, "<h2>Subtitle</h2>"
  end

  def test_paragraph
    md = "Hello world.\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<p>Hello world.</p>"
  end

  def test_bold_and_italic
    md = "This is **bold** and *italic*.\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<strong>bold</strong>"
    assert_includes html, "<em>italic</em>"
  end

  def test_inline_code
    md = "Use `puts` here.\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<code>puts</code>"
  end

  def test_link
    md = "[Ruby](https://www.ruby-lang.org)\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, '<a href="https://www.ruby-lang.org">Ruby</a>'
  end

  def test_bullet_list
    md = "- one\n- two\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<ul>"
    assert_includes html, "<li>one</li>"
    assert_includes html, "<li>two</li>"
    assert_includes html, "</ul>"
  end

  def test_ordered_list
    md = "1. first\n2. second\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<ol>"
    assert_includes html, "<li>first</li>"
    assert_includes html, "</ol>"
  end

  def test_fenced_code_block
    md = "```ruby\nputs 'hi'\n```\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "<pre><code>"
    assert_includes html, "puts 'hi'"
    refute_includes html, "```"
  end

  def test_html_escaping
    md = "a < b & c > d\n"
    html = ConverterFile::Converters::MarkdownHtml.new.convert(md)
    assert_includes html, "a &lt; b &amp; c &gt; d"
  end
end
