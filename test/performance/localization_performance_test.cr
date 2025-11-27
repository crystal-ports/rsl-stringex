require "../test_helper"

class LocalizationPerformanceTest < Minitest::Test
  def setup
    Stringex::Localization.reset!
  end

  def test_internal_backend_performance
    start_time = Time.monotonic
    100.times { "alskdjfal".to_url }
    elapsed = Time.monotonic - start_time

    # Just verify it completes in reasonable time (< 1 second)
    assert elapsed.total_seconds < 1.0, "Performance test took too long: #{elapsed.total_seconds}s"
  end
end
