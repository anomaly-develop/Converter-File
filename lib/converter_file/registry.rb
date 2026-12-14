module ConverterFile
  module Registry
    @converters = {}

    class << self
      def register(from:, to:, converter:)
        @converters[[from, to]] = converter
      end

      def lookup(from:, to:)
        @converters.fetch([from, to]) do
          raise UnsupportedConversion, "Unsupported conversion: #{from} -> #{to}"
        end
      end

      def supported_pairs
        @converters.keys
      end
    end
  end
end
