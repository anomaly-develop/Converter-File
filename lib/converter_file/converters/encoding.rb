module ConverterFile
  module Converters
    class EncodingConverter < Base
      def self.from
        "text"
      end

      def self.to
        "text"
      end

      def convert(content, **opts)
        from_enc = opts[:from_encoding] || "UTF-8"
        to_enc = opts[:to_encoding]
        raise UsageError, "--to-encoding is required" unless to_enc

        raw = content.dup
        raw.force_encoding(Encoding.find(from_enc))
        unless raw.valid_encoding?
          raise InvalidData, "Content is not valid #{from_enc}"
        end

        raw.encode(Encoding.find(to_enc))
      rescue ArgumentError => e
        raise InvalidData, "Unknown encoding: #{e.message}"
      end
    end
  end
end
