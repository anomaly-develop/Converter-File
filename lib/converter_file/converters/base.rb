require "csv"
require "json"

module ConverterFile
  module Converters
    class Base
      EXT_FORMATS = {
        ".json" => "json",
        ".yaml" => "yaml",
        ".yml" => "yaml",
        ".csv" => "csv",
        ".md" => "md",
        ".markdown" => "md",
        ".html" => "html",
        ".htm" => "html",
        ".b64" => "b64",
        ".base64" => "b64"
      }.freeze

      def self.from
        raise NotImplementedError, "#{name}.from must be implemented"
      end

      def self.to
        raise NotImplementedError, "#{name}.to must be implemented"
      end

      def convert(_content, **_opts)
        raise NotImplementedError, "#{self.class.name}#convert must be implemented"
      end

      def self.parse_ext(path)
        ext = File.extname(path.to_s).downcase
        EXT_FORMATS.fetch(ext, "text")
      end

      def self.to_utf8(content)
        content.dup.force_encoding(Encoding::UTF_8)
      end

      def self.hashes_to_csv(rows, delimiter:, header:)
        headers = rows.flat_map(&:keys).uniq
        CSV.generate(col_sep: delimiter) do |csv|
          csv << headers if header
          rows.each do |row|
            csv << headers.map { |h| cell_value(row[h]) }
          end
        end
      end

      def self.csv_to_hashes(rows, delimiter:, header:)
        parsed = CSV.parse(rows, col_sep: delimiter) || []
        return [] if parsed.empty?

        if header
          keys = parsed.shift
          parsed.map { |r| keys.zip(r).to_h }
        else
          parsed.map do |r|
            r.each_with_index.to_h { |v, i| ["col#{i + 1}", v] }
          end
        end
      end

      def self.cell_value(value)
        case value
        when Hash, Array then JSON.generate(value)
        when nil then ""
        else value
        end
      end
      private_class_method :cell_value
    end
  end
end
