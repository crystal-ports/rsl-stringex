module Stringex
  module Configuration
    class StringExtensions
      alias OptionValue = Bool | Int32 | String | Array(String) | Nil

      @@system_wide_customizations = {} of String => OptionValue

      def self.default_settings : Hash(String, OptionValue)
        hash = {} of String => OptionValue
        hash["allow_slash"] = false
        hash["exclude"] = [] of String
        hash["force_downcase"] = true
        hash["limit"] = nil
        hash["replace_whitespace_with"] = "-"
        hash["truncate_words"] = true
        hash
      end

      def self.system_wide_customizations
        @@system_wide_customizations
      end

      def self.configure(&)
        yield self
      end

      def self.unconfigure!
        @@system_wide_customizations = {} of String => OptionValue
      end

      def default_settings : Hash(String, OptionValue)
        self.class.default_settings.merge(@@system_wide_customizations)
      end
    end
  end
end
