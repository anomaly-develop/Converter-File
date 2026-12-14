module ConverterFile
  class Runner
    def run(input_path, output_path, force: false, **opts)
      unless File.file?(input_path)
        raise MissingInput, "Input file not found: #{input_path}"
      end

      if File.exist?(output_path) && !force
        raise OutputExists,
              "Output already exists: #{output_path} (use --force to overwrite)"
      end

      from_fmt = Converters::Base.parse_ext(input_path)
      to_fmt = Converters::Base.parse_ext(output_path)

      content = File.binread(input_path)
      converter = Registry.lookup(from: from_fmt, to: to_fmt)
      result = converter.new.convert(content, **opts)

      File.binwrite(output_path, result)
      result
    end
  end
end
