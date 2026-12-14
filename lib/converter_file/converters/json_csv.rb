require "json"
require "csv"

module ConverterFile
  module Converters
    class JsonCsv < Base
      def self.from
        "json"
      end

      def self.to
        "csv"
      end

      def convert(content, **opts)
        data = JSON.parse(self.class.to_utf8(content))
        unless data.is_a?(Array) && data.all? { |row| row.is_a?(Hash) }
          raise InvalidData, "JSON must be an array of flat objects to convert to CSV"
        end

        self.class.hashes_to_csv(
          data,
          delimiter: opts[:delimiter] || ",",
          header: opts.fetch(:header, true)
        )
      rescue JSON::ParserError => e
        raise InvalidData, "Invalid JSON: #{e.message}"
      end
    end

    class CsvJson < Base
      def self.from
        "csv"
      end

      def self.to
        "json"
      end

      def convert(content, **opts)
        rows = self.class.csv_to_hashes(
          self.class.to_utf8(content),
          delimiter: opts[:delimiter] || ",",
          header: opts.fetch(:header, true)
        )
        JSON.pretty_generate(rows)
      rescue CSV::MalformedCSVError => e
        raise InvalidData, "Invalid CSV: #{e.message}"
      end
    end
  end

  Registry.register(from: "json", to: "csv", converter: Converters::JsonCsv)
  Registry.register(from: "csv", to: "json", converter: Converters::CsvJson)
end
