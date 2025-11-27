require "../test_helper"

class VersionTest < Minitest::Test
  def test_version_is_exposed
    assert Stringex::VERSION
    assert_equal "2.8.6", Stringex::VERSION
  end
end
