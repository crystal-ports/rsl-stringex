module Stringex
  module Localization
    module Backend
      class Internal
        DEFAULT_LOCALE = "en"

        @@locale : String?
        @@default_locale : String?
        @@translations = Hash(String, Hash(String, Hash(String, String))).new do |h, k|
          h[k] = Hash(String, Hash(String, String)).new do |h2, k2|
            h2[k2] = Hash(String, String).new
          end
        end

        def self.locale : String
          @@locale || default_locale
        end

        def self.locale=(new_locale : String)
          @@locale = new_locale
        end

        def self.default_locale : String
          @@default_locale || DEFAULT_LOCALE
        end

        def self.default_locale=(new_locale : String)
          @@default_locale = new_locale
          @@locale = new_locale
        end

        def self.with_locale(new_locale : String, &)
          original_locale = locale
          self.locale = new_locale
          yield
        ensure
          self.locale = original_locale.not_nil!
        end

        def self.translations
          @@translations
        end

        def self.store_translations(locale : String, scope : String, data : Hash(String, String))
          existing = @@translations[locale][scope]
          @@translations[locale][scope] = existing.merge(data)
        end

        def self.initial_translation(scope : String, key : String, locale : String) : String?
          @@translations[locale]?.try(&.[scope]?.try(&.[key]?))
        end

        def self.reset!
          @@locale = nil
          @@default_locale = nil
          @@translations = Hash(String, Hash(String, Hash(String, String))).new do |h, k|
            h[k] = Hash(String, Hash(String, String)).new do |h2, k2|
              h2[k2] = Hash(String, String).new
            end
          end
        end
      end
    end
  end
end
