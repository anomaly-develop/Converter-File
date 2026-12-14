module ConverterFile
  class Error < StandardError; end

  class UnsupportedConversion < Error; end
  class MissingInput < Error; end
  class OutputExists < Error; end
  class InvalidData < Error; end
  class UsageError < Error; end
end
