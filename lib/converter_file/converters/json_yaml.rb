require "json"
require "yaml"

module ConverterFile
  module Converters
    class JsonYaml < Base
      def self.from
        "json"
      end

      def self.to
        "yaml"
      end

      def convert(content, **_opts)
        data = JSON.parse(self.class.to_utf8(content))
        YAML.dump(data)
      rescue JSON::ParserError => e
        raise InvalidData, "Invalid JSON: #{e.message}"
      end
    end

    class YamlJson < Base
      def self.from
        "yaml"
      end

      def self.to
        "json"
      end

      def convert(content, **_opts)
        data = YAML.safe_load(
          self.class.to_utf8(content),
          permitted_classes: [Date, Time],
          aliases: true
        )
        JSON.pretty_generate(data)
      rescue Psych::Exception => e
        raise InvalidData, "Invalid YAML: #{e.message}"
      end
    end
  end

  Registry.register(from: "json", to: "yaml", converter: Converters::JsonYaml)
  Registry.register(from: "yaml", to: "json", converter: Converters::YamlJson)
end
