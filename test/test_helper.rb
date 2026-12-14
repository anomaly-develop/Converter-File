require "minitest/autorun"
require "converter_file"
require "tmpdir"
require "stringio"

module ConverterFile
  module TestHelpers
    def tmp_dir
      Dir.mktmpdir("converter-file") do |dir|
        yield dir
      end
    end

    def run_cli(argv)
      out = StringIO.new
      err = StringIO.new
      code = CLI.new(argv, stdout: out, stderr: err).run
      [code, out.string, err.string]
    end
  end
end
