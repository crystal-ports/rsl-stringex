require "./conversion_expressions"
require "../configuration/string_extensions"

module Stringex
  module Localization
    class Converter
      alias OptionValue = Configuration::StringExtensions::OptionValue

      getter ending_whitespace : String?
      getter options : Hash(String, OptionValue)
      getter starting_whitespace : String?
      property string : String

      def initialize(input_string : String, options = {} of String => OptionValue)
        @string = input_string.dup
        @options = Stringex::Configuration::StringExtensions.default_settings.merge(options)

        if match = input_string.match(/^(\s+)/)
          @starting_whitespace = match[1] unless match[1].empty?
        end

        if match = input_string.match(/(\s+)$/)
          @ending_whitespace = match[1] unless match[1].empty?
        end
      end

      def cleanup_accented_html_entities!
        @string = @string.gsub(expressions.accented_html_entity, "\\1")
      end

      def cleanup_characters!
        @string = @string.gsub(expressions.cleanup_characters, " ")
      end

      def cleanup_html_entities!
        @string = @string.gsub(expressions.cleanup_html_entities, "")
      end

      def cleanup_smart_punctuation!
        expressions.smart_punctuation.each do |expression, replacement|
          @string = @string.gsub(expression, replacement)
        end
      end

      def normalize_currency!
        @string = @string.gsub(/(\d+),(\d+)/, "\\1\\2")
      end

      def smart_strip!
        @string = @string.strip
        @string = "#{starting_whitespace}#{@string}#{ending_whitespace}"
      end

      def strip!
        @string = @string.strip
      end

      def strip_html_tags!
        @string = @string.gsub(expressions.html_tag, "")
      end

      def translate!(*conversions)
        conversions.each do |conversion|
          case conversion
          when Scopes::ELLIPSES
            ellipses
          when Scopes::CURRENCIES
            currencies
          when Scopes::ABBREVIATIONS
            abbreviations
          when Scopes::CHARACTERS
            characters
          when Scopes::APOSTROPHES
            apostrophes
          when Scopes::HTML_ENTITIES
            html_entities
          when Scopes::VULGAR_FRACTIONS
            vulgar_fractions
          when Scopes::UNREADABLE_CONTROL_CHARACTERS
            unreadable_control_characters
          end
        end
      end

      protected def unreadable_control_characters
        @string = @string.gsub(expressions.unreadable_control_characters, "")
      end

      protected def abbreviations
        @string = @string.gsub(expressions.abbreviation) do |x|
          x.gsub(".", "")
        end
      end

      protected def apostrophes
        @string = @string.gsub(expressions.apostrophe, "\\1\\2")
      end

      protected def characters
        expressions.characters.each do |key, expression|
          next if key == "slash" && @options["allow_slash"]?
          replacement = translate(key)
          replacement = " #{replacement} " unless replacement.empty? || key == "dot"
          @string = @string.gsub(expression, replacement)
        end
      end

      protected def currencies
        if has_currencies?
          expressions.currencies_complex.each do |key, expression|
            @string = @string.gsub(expression, " #{translate(key, Scopes::CURRENCIES)} ")
          end
          expressions.currencies_simple.each do |key, expression|
            @string = @string.gsub(expression, " #{translate(key, Scopes::CURRENCIES)} ")
          end
        end
      end

      protected def ellipses
        if expr = expressions.characters["ellipsis"]?
          @string = @string.gsub(expr, " #{translate("ellipsis")} ")
        end
      end

      protected def html_entities
        expressions.html_entities.each do |key, expression|
          @string = @string.gsub(expression, translate(key, Scopes::HTML_ENTITIES))
        end
        @string = @string.squeeze(' ')
      end

      protected def vulgar_fractions
        expressions.vulgar_fractions.each do |key, expression|
          @string = @string.gsub(expression, translate(key, Scopes::VULGAR_FRACTIONS))
        end
      end

      private def expressions
        ConversionExpressions
      end

      private def has_currencies?
        @string.matches?(ConversionExpressions::CURRENCIES_SUPPORTED)
      end

      private def translate(key : String, scope : String = Scopes::CHARACTERS) : String
        Localization.translate(scope, key) || ""
      end
    end
  end
end
