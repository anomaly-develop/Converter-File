module ConverterFile
  module Converters
    class TextTransform < Base
      def self.from
        "text"
      end

      def self.to
        "text"
      end

      def convert(content, **opts)
        unless opts[:to_encoding] || opts[:to_eol]
          raise UsageError,
                "text -> text requires --to-encoding and/or --to-eol"
        end

        result = content.dup
        result = LineEndings.new.convert(result, **opts) if opts[:to_eol]
        result = EncodingConverter.new.convert(result, **opts) if opts[:to_encoding]
        result
      end
    end
  end

  Registry.register(from: "text", to: "text", converter: Converters::TextTransform)
end
