require "optparse"

module ConverterFile
  class CLI
    def initialize(argv, stdout: $stdout, stderr: $stderr)
      @argv = argv.dup
      @stdout = stdout
      @stderr = stderr
    end

    def run
      command = @argv.shift

      case command
      when "convert" then cmd_convert
      when "formats" then cmd_formats
      when "version" then cmd_version
      when "help" then cmd_help
      when nil then cmd_help
      else
        raise UsageError, "Unknown command: #{command}"
      end
    rescue UsageError => e
      @stderr.puts "Error: #{e.message}"
      @stderr.puts
      @stderr.puts usage_text
      2
    rescue Error => e
      @stderr.puts "Error: #{e.message}"
      1
    rescue OptionParser::ParseError => e
      @stderr.puts "Error: #{e.message}"
      @stderr.puts
      @stderr.puts usage_text
      2
    rescue SystemCallError => e
      @stderr.puts "Error: #{e.message}"
      1
    end

    private

    def cmd_convert
      opts = { force: false, header: true }

      parser = OptionParser.new do |o|
        o.banner = "Usage: converter-file convert <input> <output> [options]"
        o.on("-f", "--force", "Overwrite output if it exists") do
          opts[:force] = true
        end
        o.on("--from-encoding ENC", "Source encoding (default: UTF-8)") do |v|
          opts[:from_encoding] = v
        end
        o.on("--to-encoding ENC", "Target encoding for text conversion") do |v|
          opts[:to_encoding] = v
        end
        o.on("--to-eol EOL", "Line endings: lf, crlf, or cr") do |v|
          opts[:to_eol] = v
        end
        o.on("--delimiter CHAR", "CSV delimiter (default: ,)") do |v|
          opts[:delimiter] = v
        end
        o.on("--no-header", "CSV has no header row") do
          opts[:header] = false
        end
      end
      parser.parse!(@argv)

      input, output = @argv
      unless input && output
        raise UsageError, "convert requires <input> and <output>"
      end

      Runner.new.run(input, output, **opts)
      @stdout.puts "Converted #{input} -> #{output}"
      0
    end

    def cmd_formats
      @stdout.puts "Supported conversions:"
      Registry.supported_pairs.sort.each do |from, to|
        @stdout.puts "  #{from} -> #{to}"
      end
      0
    end

    def cmd_version
      @stdout.puts "converter-file #{VERSION}"
      0
    end

    def cmd_help
      @stdout.puts usage_text
      0
    end

    def usage_text
      <<~TEXT
        Converter File - convert files between formats

        Usage:
          converter-file convert <input> <output> [options]
          converter-file formats
          converter-file version
          converter-file help

        Commands:
          convert    Convert a file (format inferred from extensions)
          formats    List supported conversions
          version    Print version
          help       Show this help

        Convert options:
          -f, --force              Overwrite output if it exists
              --from-encoding ENC  Source encoding (default: UTF-8)
              --to-encoding ENC    Target encoding (text -> text)
              --to-eol EOL         Line endings: lf, crlf, or cr
              --delimiter CHAR     CSV delimiter (default: ,)
              --no-header          CSV without header row

        Examples:
          converter-file convert data.json data.yaml
          converter-file convert data.csv data.json --delimiter ";"
          converter-file convert notes.txt notes.md --to-eol lf
          converter-file convert photo.png photo.b64
      TEXT
    end
  end
end
