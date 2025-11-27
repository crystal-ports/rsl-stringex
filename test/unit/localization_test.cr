require "../test_helper"

class LocalizationTest < Minitest::Test
  def setup
    Stringex::Localization.reset!
  end

  def test_stores_translations
    data = {"one" => "number one", "two" => "number two"}
    Stringex::Localization.store_translations("en", "test_store", data)

    data.each do |key, value|
      assert_equal value, Stringex::Localization.translate("test_store", key)
    end
  end

  def test_can_translate
    data = {"one" => "number one", "two" => "number two"}
    Stringex::Localization.store_translations("en", "test_translate", data)

    data.each do |key, value|
      assert_equal value, Stringex::Localization.translate("test_translate", key)
    end
  end

  def test_returns_default_if_none_found
    assert_equal "my default", Stringex::Localization.translate("test_default", "nonexistent", {"default" => "my default"})
  end

  def test_returns_nil_if_no_default
    assert_nil Stringex::Localization.translate("test_no_default", "nonexistent")
  end

  def test_falls_back_to_default_locale
    Stringex::Localization.default_locale = "es"
    Stringex::Localization.locale = "da"

    data = {"one" => "number one", "two" => "number two"}
    Stringex::Localization.store_translations("es", "test_default_locale", data)

    data.each do |key, value|
      assert_equal value, Stringex::Localization.translate("test_default_locale", key)
    end
  end

  def test_with_locale
    Stringex::Localization.locale = "fr"
    assert_equal "fr", Stringex::Localization.locale
    locale_set_in_block : String? = nil
    Stringex::Localization.with_locale("da") do
      locale_set_in_block = Stringex::Localization.locale
    end
    assert_equal "da", locale_set_in_block
    assert_equal "fr", Stringex::Localization.locale
  end

  def test_allows_blank_translations
    assert_equal "Test blank", "Test&nbsp;blank".convert_miscellaneous_html_entities

    Stringex::Localization.store_translations("en", "html_entities", {"nbsp" => ""})
    assert_equal "Testblank", "Test&nbsp;blank".convert_miscellaneous_html_entities
  end
end
