require_relative "test_helper"

class TestCli < Minitest::Test
  include ConverterFile::TestHelpers

  def test_help_returns_zero
    code, out, = run_cli(%w[help])
    assert_equal 0, code
    assert_includes out, "Usage:"
    assert_includes out, "converter-file convert"
  end

  def test_no_args_shows_help
    code, out, = run_cli([])
    assert_equal 0, code
    assert_includes out, "Usage:"
  end

  def test_version
    code, out, = run_cli(%w[version])
    assert_equal 0, code
    assert_includes out, "converter-file #{ConverterFile::VERSION}"
  end

  def test_formats_lists_pairs
    code, out, = run_cli(%w[formats])
    assert_equal 0, code
    assert_includes out, "json -> yaml"
    assert_includes out, "md -> html"
  end

  def test_unknown_command_exits_two
    code, _out, err = run_cli(%w[frobnicate])
    assert_equal 2, code
    assert_includes err, "Unknown command"
  end

  def test_convert_missing_args_exits_two
    code, _out, err = run_cli(%w[convert only-one])
    assert_equal 2, code
    assert_includes err, "requires"
  end

  def test_convert_missing_input_exits_one
    tmp_dir do |dir|
      code, _out, err = run_cli(
        ["convert", File.join(dir, "no.json"), File.join(dir, "o.yaml")]
      )
      assert_equal 1, code
      assert_includes err, "not found"
    end
  end

  def test_convert_success
    tmp_dir do |dir|
      input = File.join(dir, "in.json")
      output = File.join(dir, "out.yaml")
      File.write(input, '[{"x":1}]')

      code, out, err = run_cli(["convert", input, output])
      assert_equal 0, code, err
      assert_includes out, "Converted"
      assert_equal [{ "x" => 1 }], YAML.safe_load(File.read(output))
    end
  end

  def test_convert_without_force_exits_one
    tmp_dir do |dir|
      input = File.join(dir, "in.json")
      output = File.join(dir, "out.yaml")
      File.write(input, "[]")
      File.write(output, "keep")

      code, _out, err = run_cli(["convert", input, output])
      assert_equal 1, code
      assert_includes err, "--force"
      assert_equal "keep", File.read(output)
    end
  end

  def test_convert_with_force
    tmp_dir do |dir|
      input = File.join(dir, "in.json")
      output = File.join(dir, "out.yaml")
      File.write(input, '[{"x":1}]')
      File.write(output, "old")

      code, _out, err = run_cli(["convert", input, output, "--force"])
      assert_equal 0, code, err
      assert_equal [{ "x" => 1 }], YAML.safe_load(File.read(output))
    end
  end
end
