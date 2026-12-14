module ConverterFile
  module Converters
    class MarkdownHtml < Base
      HEADING_RE = /\A([#]{1,6})\s+(.*)\z/.freeze
      UL_RE = /\A\s*[-*]\s+(.*)\z/.freeze
      OL_RE = /\A\s*\d+\.\s+(.*)\z/.freeze

      def self.from
        "md"
      end

      def self.to
        "html"
      end

      def convert(content, **_opts)
        lines = self.class.to_utf8(content).split("\n")
        html = []
        paragraph = []
        code_buf = []
        in_code = false
        list_type = nil

        flush_paragraph = lambda do
          next if paragraph.empty?

          html << "<p>#{inline(paragraph.join(' '))}</p>"
          paragraph.clear
        end

        close_list = lambda do
          next unless list_type

          html << (list_type == :ul ? "</ul>" : "</ol>")
          list_type = nil
        end

        lines.each do |line|
          if line.start_with?("```")
            flush_paragraph.call
            close_list.call
            if in_code
              html << "<pre><code>#{escape(code_buf.join("\n"))}</code></pre>"
              code_buf = []
              in_code = false
            else
              in_code = true
            end
            next
          end

          if in_code
            code_buf << line
            next
          end

          if (m = line.match(HEADING_RE))
            flush_paragraph.call
            close_list.call
            level = m[1].length
            html << "<h#{level}>#{inline(m[2])}</h#{level}>"
          elsif (m = line.match(UL_RE))
            flush_paragraph.call
            if list_type != :ul
              close_list.call
              html << "<ul>"
              list_type = :ul
            end
            html << "<li>#{inline(m[1])}</li>"
          elsif (m = line.match(OL_RE))
            flush_paragraph.call
            if list_type != :ol
              close_list.call
              html << "<ol>"
              list_type = :ol
            end
            html << "<li>#{inline(m[1])}</li>"
          elsif line.strip.empty?
            flush_paragraph.call
            close_list.call
          else
            close_list.call
            paragraph << line.strip
          end
        end

        if in_code
          html << "<pre><code>#{escape(code_buf.join("\n"))}</code></pre>"
        end
        flush_paragraph.call
        close_list.call

        html.join("\n") + "\n"
      end

      private

      def inline(text)
        t = escape(text)
        t = t.gsub(/`([^`]+)`/, '<code>\1</code>')
        t = t.gsub(/\*\*([^*]+)\*\*/, '<strong>\1</strong>')
        t = t.gsub(/\*([^*]+)\*/, '<em>\1</em>')
        t = t.gsub(/\[([^\]]+)\]\(([^)\s]+)\)/, '<a href="\2">\1</a>')
        t
      end

      def escape(text)
        text.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;")
      end
    end
  end

  Registry.register(from: "md", to: "html", converter: Converters::MarkdownHtml)
end
