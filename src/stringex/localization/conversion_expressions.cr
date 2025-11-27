module Stringex
  module Localization
    module ConversionExpressions
      ABBREVIATION = /(\s|\(|^)([[:alpha:]](\.[[:alpha:]])+(\.?)[[:alpha:]]*(\s|\)|$))/

      ACCENTED_HTML_ENTITY = /&([A-Za-z])(grave|acute|circ|tilde|uml|ring|cedil|slash);/

      APOSTROPHE = /(^|[[:alpha:]])'|`([[:alpha:]]|$)/

      CHARACTERS = {
        "and"      => /\s*&\s*/,
        "at"       => /\s*@\s*/,
        "degrees"  => /\s*°\s*/,
        "divide"   => /\s*÷\s*/,
        "dot"      => /(\S|^)\.(\S)/,
        "ellipsis" => /\s*\.{3,}\s*/,
        "equals"   => /\s*=\s*/,
        "number"   => /\s*#/,
        "percent"  => /\s*%\s*/,
        "plus"     => /\s*\+\s*/,
        "slash"    => /\s*(\\|\/|／)\s*/,
        "star"     => /\s*\*\s*/,
      }

      CLEANUP_CHARACTERS = /[\.,:;(){}\[\]\?!\^'ʼ"`~_\|<>]/
      CLEANUP_HTML_ENTITIES = /&[^;]+;/

      CURRENCIES_SUPPORTED_SIMPLE = {
        "generic" => /¤/,
        "dollars" => /\$/,
        "euros"   => /€/,
        "pounds"  => /£/,
        "yen"     => /¥/,
        "reais"   => /R\$/,
      }

      CURRENCIES_SUPPORTED_COMPLEX = {
        "dollars" => "dollars_cents",
        "euros"   => "euros_cents",
        "pounds"  => "pounds_pence",
        "reais"   => "reais_cents",
      }

      CURRENCIES_SUPPORTED = /¤|\$|€|£|¥|R\$/

      CURRENCIES_SIMPLE = {
        "generic" => /(?:\s|^)¤(\d*)(?:\s|$)/,
        "dollars" => /(?:\s|^)\$(\d*)(?:\s|$)/,
        "euros"   => /(?:\s|^)€(\d*)(?:\s|$)/,
        "pounds"  => /(?:\s|^)£(\d*)(?:\s|$)/,
        "yen"     => /(?:\s|^)¥(\d*)(?:\s|$)/,
        "reais"   => /(?:\s|^)R\$(\d*)(?:\s|$)/,
      }

      CURRENCIES_COMPLEX = {
        "dollars_cents" => /(?:\s|^)\$(\d+)\.(\d+)(?:\s|$)/,
        "euros_cents"   => /(?:\s|^)€(\d+)\.(\d+)(?:\s|$)/,
        "pounds_pence"  => /(?:\s|^)£(\d+)\.(\d+)(?:\s|$)/,
        "reais_cents"   => /(?:\s|^)R\$(\d+)\.(\d+)(?:\s|$)/,
      }

      CURRENCIES = CURRENCIES_SIMPLE.merge(CURRENCIES_COMPLEX)

      HTML_ENTITIES = {
        "amp"          => /&(#38|amp);/,
        "cent"         => /&(#162|cent);/,
        "copy"         => /&(#169|copy);/,
        "deg"          => /&(#176|deg);/,
        "divide"       => /&(#247|divide);/,
        "double_quote" => /&(#34|#822[012]|quot|ldquo|rdquo|dbquo);/,
        "ellipsis"     => /&(#8230|hellip);/,
        "en_dash"      => /&(#8211|ndash);/,
        "em_dash"      => /&(#8212|mdash);/,
        "frac14"       => /&(#188|frac14);/,
        "frac12"       => /&(#189|frac12);/,
        "frac34"       => /&(#190|frac34);/,
        "gt"           => /&(#62|gt);/,
        "lt"           => /&(#60|lt);/,
        "nbsp"         => /&(#160|nbsp);/,
        "pound"        => /&(#163|pound);/,
        "reg"          => /&(#174|reg);/,
        "single_quote" => /&(#39|#821[678]|apos|lsquo|rsquo|sbquo);/,
        "times"        => /&(#215|times);/,
        "trade"        => /&(#8482|trade);/,
        "yen"          => /&(#165|yen);/,
      }

      HTML_TAG = /<[!\/?\[]?([\w:-]+|--)(\s+(([\w:-]+)(\s*=\s*([A-Za-z0-9]+|('[^']*?'|"[^"]*?")))?(\s+([\w:-]+)(\s*=\s*([A-Za-z0-9]+|('[^']*?'|"[^"]*?")))?)*))?\s*([!\/?\]]+|--)?>/

      SMART_PUNCTUATION = {
        /("|"|\302\223|\302\224|\303\222|\303\223)/ => "\"",
        /('|'|\302\221|\302\222|\303\225)/          => "'",
        /…/                                         => "...",
      }

      UNREADABLE_CONTROL_CHARACTERS = /[[:cntrl:]]/

      VULGAR_FRACTIONS = {
        "half"          => /(&#189;|&frac12;|½)/,
        "one_third"     => /(&#8531;|⅓)/,
        "two_thirds"    => /(&#8532;|⅔)/,
        "one_fourth"    => /(&#188;|&frac14;|¼)/,
        "three_fourths" => /(&#190;|&frac34;|¾)/,
        "one_fifth"     => /(&#8533;|⅕)/,
        "two_fifths"    => /(&#8534;|⅖)/,
        "three_fifths"  => /(&#8535;|⅗)/,
        "four_fifths"   => /(&#8536;|⅘)/,
        "one_sixth"     => /(&#8537;|⅙)/,
        "five_sixths"   => /(&#8538;|⅚)/,
        "one_eighth"    => /(&#8539;|⅛)/,
        "three_eighths" => /(&#8540;|⅜)/,
        "five_eighths"  => /(&#8541;|⅝)/,
        "seven_eighths" => /(&#8542;|⅞)/,
      }

      WHITESPACE = /\s+/

      def self.abbreviation
        ABBREVIATION
      end

      def self.accented_html_entity
        ACCENTED_HTML_ENTITY
      end

      def self.apostrophe
        APOSTROPHE
      end

      def self.characters
        CHARACTERS
      end

      def self.cleanup_characters
        CLEANUP_CHARACTERS
      end

      def self.cleanup_html_entities
        CLEANUP_HTML_ENTITIES
      end

      def self.currencies
        CURRENCIES
      end

      def self.currencies_simple
        CURRENCIES_SIMPLE
      end

      def self.currencies_complex
        CURRENCIES_COMPLEX
      end

      def self.html_entities
        HTML_ENTITIES
      end

      def self.html_tag
        HTML_TAG
      end

      def self.smart_punctuation
        SMART_PUNCTUATION
      end

      def self.unreadable_control_characters
        UNREADABLE_CONTROL_CHARACTERS
      end

      def self.vulgar_fractions
        VULGAR_FRACTIONS
      end

      def self.whitespace
        WHITESPACE
      end
    end
  end
end
