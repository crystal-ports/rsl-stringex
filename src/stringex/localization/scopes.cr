module Stringex
  module Localization
    module Scopes
      CHARACTERS                    = "characters"
      CURRENCIES                    = "currencies"
      HTML_ENTITIES                 = "html_entities"
      VULGAR_FRACTIONS              = "vulgar_fractions"
      TRANSLITERATIONS              = "transliterations"
      ELLIPSES                      = "ellipses"
      ABBREVIATIONS                 = "abbreviations"
      APOSTROPHES                   = "apostrophes"
      UNREADABLE_CONTROL_CHARACTERS = "unreadable_control_characters"

      # Scopes that can be loaded from locale YAML files
      LOADABLE = [
        CHARACTERS,
        CURRENCIES,
        HTML_ENTITIES,
        VULGAR_FRACTIONS,
        TRANSLITERATIONS,
      ]
    end
  end
end
