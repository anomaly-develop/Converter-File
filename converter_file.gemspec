require_relative "lib/converter_file/version"

Gem::Specification.new do |spec|
  spec.name = "converter-file"
  spec.version = ConverterFile::VERSION
  spec.authors = ["anomaly-develop"]
  spec.email = ["billiamhia@gmail.com"]

  spec.summary = "CLI tool to convert files between formats"
  spec.description = "Convert JSON, YAML, CSV, Markdown, text encodings, " \
                     "line endings, and Base64 from the command line. " \
                     "Built as a Ruby learning project."
  spec.homepage = "https://github.com/anomaly-develop/Converter-File"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.files = Dir["lib/**/*.rb", "bin/*", "README.md", "LICENSE"]
  spec.bindir = "bin"
  spec.executables = ["converter-file"]
  spec.require_paths = ["lib"]

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rake", "~> 13.0"
end
