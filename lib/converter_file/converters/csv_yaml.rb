require "yaml"
require "csv"

module ConverterFile
  module Converters
    class CsvYaml < Base
      def self.from
        "csv"
      end

      def self.to
        "yaml"
      end

      def convert(content, **opts)
        rows = self.class.csv_to_hashes(
          self.class.to_utf8(content),
          delimiter: opts[:delimiter] || ",",
          header: opts.fetch(:header, true)
        )
        YAML.dump(rows)
      rescue CSV::MalformedCSVError => e
        raise InvalidData, "Invalid CSV: #{e.message}"
      end
    end

    class YamlCsv < Base
      def self.from
        "yaml"
      end

      def self.to
        "csv"
      end

      def convert(content, **opts)
        data = YAML.safe_load(
          self.class.to_utf8(content),
          permitted_classes: [Date, Time],
          aliases: true
        )
        unless data.is_a?(Array) && data.all? { |row| row.is_a?(Hash) }
          raise InvalidData, "YAML must be an array of flat objects to convert to CSV"
        end

        self.class.hashes_to_csv(
          data,
          delimiter: opts[:delimiter] || ",",
          header: opts.fetch(:header, true)
        )
      rescue Psych::Exception => e
        raise InvalidData, "Invalid YAML: #{e.message}"
      end
    end
  end

  Registry.register(from: "csv", to: "yaml", converter: Converters::CsvYaml)
  Registry.register(from: "yaml", to: "csv", converter: Converters::YamlCsv)
end
