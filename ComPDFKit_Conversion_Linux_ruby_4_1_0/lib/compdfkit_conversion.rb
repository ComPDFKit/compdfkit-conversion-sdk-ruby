require_relative "compdfkit_conversion/version"
require_relative "compdfkit_conversion/error_code"
require_relative "compdfkit_conversion/enums"
require_relative "compdfkit_conversion/options"
require_relative "compdfkit_conversion/callback"
require_relative "compdfkit_conversion/native"
require_relative "compdfkit_conversion/library_manager"
require_relative "compdfkit_conversion/conversion"

module ComPDFKitConversion
  DEFAULT_DOCUMENT_AI_MODEL_PATH = File.expand_path("compdfkit_conversion/model/documentai.model", __dir__)
end