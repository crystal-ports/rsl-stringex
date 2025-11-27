require "yaml"
require "./localization/scopes"
require "./localization/default_conversions"
require "./localization/conversion_expressions"
require "./localization/backend/internal"
require "./localization/converter"

module Stringex
  module Localization
    extend self

    LOCALES_PATH = File.join(__DIR__, "..", "..", "locales")

    @@backend : Backend::Internal.class = Backend::Internal
    @@loaded_locales = Set(String).new

    def backend
      @@backend
    end

    def backend=(value : String)
      case value
      when "internal"
        @@backend = Backend::Internal
      else
        raise "Invalid backend: #{value}. Only 'internal' is supported in Crystal."
      end
    end

    def store_translations(locale : String, scope : String, data : Hash(String, String))
      backend.store_translations(locale, scope, data)
    end

    def translate(scope : String, key : String, options = {} of String => String) : String?
      return nil if key == "."

      loc = options["locale"]? || locale

      translation = initial_translation(scope, key, loc)

      return translation unless translation.nil?

      if loc != default_locale
        translate(scope, key, {"locale" => default_locale})
      else
        default_conversion(scope, key) || options["default"]?
      end
    end

    def locale : String
      backend.locale
    end

    def locale=(new_locale : String)
      backend.locale = new_locale
      load_translations(new_locale)
    end

    def default_locale : String
      backend.default_locale
    end

    def default_locale=(new_locale : String)
      backend.default_locale = new_locale
    end

    def with_locale(new_locale : String, &)
      loc = new_locale == "default" ? default_locale : new_locale
      backend.with_locale(loc) { yield }
    end

    def with_default_locale(&)
      with_locale(default_locale) { yield }
    end

    def reset!
      backend.reset!
      @@loaded_locales.clear
    end

    def load_translations(locale_name : String? = nil)
      loc = locale_name || locale
      return if @@loaded_locales.includes?(loc)

      locale_file = File.join(LOCALES_PATH, "#{loc}.yml")
      return unless File.exists?(locale_file)

      yaml = YAML.parse(File.read(locale_file))
      locale_data = yaml[loc]?
      return unless locale_data

      stringex_data = locale_data["stringex"]?
      return unless stringex_data

      Scopes::LOADABLE.each do |scope|
        if scope_data = stringex_data[scope]?
          data = {} of String => String
          scope_data.as_h.each do |k, v|
            data[k.as_s] = v.as_s
          end
          # Merge file data under existing, so manual translations take priority
          existing = backend.translations[loc]?.try(&.[scope]?) || {} of String => String
          backend.translations[loc][scope] = data.merge(existing)
        end
      end

      @@loaded_locales.add(loc)
    end

    def convert(string : String, options = {} of String => Configuration::StringExtensions::OptionValue, &block : Converter ->)
      converter = Converter.new(string, options)
      block.call(converter)
      converter.smart_strip!
      converter.string
    end

    private def initial_translation(scope : String, key : String, locale : String) : String?
      backend.initial_translation(scope, key, locale)
    end

    private def default_conversion(scope : String, key : String) : String?
      case scope
      when Scopes::CHARACTERS
        DefaultConversions.characters[key]?
      when Scopes::CURRENCIES
        DefaultConversions.currencies[key]?
      when Scopes::HTML_ENTITIES
        DefaultConversions.html_entities[key]?
      when Scopes::TRANSLITERATIONS
        DefaultConversions.transliterations[key]?
      when Scopes::VULGAR_FRACTIONS
        DefaultConversions.vulgar_fractions[key]?
      else
        nil
      end
    end
  end
end
