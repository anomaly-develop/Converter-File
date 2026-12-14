module ConverterFile
  module Converters
    class LineEndings < Base
      TARGETS = %w[lf crlf cr].freeze

      def self.from
        "text"
      end

      def self.to
        "text"
      end

      def convert(content, **opts)
        target = opts[:to_eol].to_s.downcase
        unless TARGETS.include?(target)
          raise UsageError, "--to-eol must be one of: #{TARGETS.join(', ')}"
        end

        text = self.class.to_utf8(content)
        normalized = text.gsub(/\r\n|\r/, "\n")

        case target
        when "lf" then normalized
        when "crlf" then normalized.gsub("\n", "\r\n")
        when "cr" then normalized.gsub("\n", "\r")
        end
      rescue ArgumentError => e
        raise InvalidData, "Content is not valid text: #{e.message}"
      end
    end
  end
end
