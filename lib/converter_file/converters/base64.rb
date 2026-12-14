require "base64"

module ConverterFile
  module Converters
    class Base64Encode < Base
      def self.from
        nil
      end

      def self.to
        "b64"
      end

      def convert(content, **_opts)
        Base64.strict_encode64(content)
      end
    end

    class Base64Decode < Base
      def self.from
        "b64"
      end

      def self.to
        nil
      end

      def convert(content, **_opts)
        Base64.strict_decode64(content)
      rescue ArgumentError => e
        raise InvalidData, "Invalid Base64: #{e.message}"
      end
    end
  end

  TEXTUAL_FORMATS = %w[text json yaml csv md html].freeze

  TEXTUAL_FORMATS.each do |fmt|
    Registry.register(from: fmt, to: "b64", converter: Converters::Base64Encode)
    Registry.register(from: "b64", to: fmt, converter: Converters::Base64Decode)
  end
end
