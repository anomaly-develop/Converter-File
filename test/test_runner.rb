require_relative "test_helper"

class TestRunner < Minitest::Test
  include ConverterFile::TestHelpers

  def test_convert_json_to_yaml_file
    tmp_dir do |dir|
      input = File.join(dir, "in.json")
      output = File.join(dir, "out.yaml")
      File.write(input, '[{"a":1}]')

      ConverterFile::Runner.new.run(input, output)

      assert File.exist?(output)
      assert_equal [{ "a" => 1 }], YAML.safe_load(File.read(output))
    end
  end

  def test_missing_input_raises
    tmp_dir do |dir|
      assert_raises(ConverterFile::MissingInput) do
        ConverterFile::Runner.new.run(
          File.join(dir, "nope.json"),
          File.join(dir, "out.yaml")
        )
      end
    end
  end

  def test_output_exists_raises_without_force
    tmp_dir do |dir|
      input = File.join(dir, "in.json")
      output = File.join(dir, "out.yaml")
      File.write(input, "[]")
      File.write(output, "existing")

      assert_raises(ConverterFile::OutputExists) do
        ConverterFile::Runner.new.run(input, output)
      end
      assert_equal "existing", File.read(output)
    end
  end

  def test_force_overwrites_output
    tmp_dir do |dir|
      input = File.join(dir, "in.json")
      output = File.join(dir, "out.yaml")
      File.write(input, '[{"a":1}]')
      File.write(output, "existing")

      ConverterFile::Runner.new.run(input, output, force: true)
      assert_equal [{ "a" => 1 }], YAML.safe_load(File.read(output))
    end
  end

  def test_unsupported_pair_raises
    tmp_dir do |dir|
      input = File.join(dir, "in.md")
      output = File.join(dir, "out.csv")
      File.write(input, "# hi")

      assert_raises(ConverterFile::UnsupportedConversion) do
        ConverterFile::Runner.new.run(input, output)
      end
    end
  end

  def test_text_transform_via_runner
    tmp_dir do |dir|
      input = File.join(dir, "in.txt")
      output = File.join(dir, "out.txt")
      File.binwrite(input, "a\r\nb\r\n")

      ConverterFile::Runner.new.run(input, output, to_eol: "lf")
      assert_equal "a\nb\n", File.binread(output)
    end
  end
end
