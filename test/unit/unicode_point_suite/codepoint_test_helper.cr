module CodepointTestHelper
  def assert_equal_encoded(expected : String, encode_mes : Array(String) | String)
    arr = encode_mes.is_a?(String) ? [encode_mes] : encode_mes
    arr.each do |encode_me|
      encoded = encode(encode_me)
      actual = encoded.to_ascii
      if expected == actual
        assert true
      else
        message = "<#{expected.inspect}> expected but was\n<#{actual.inspect}>\n"
        message += "  defined in #{Stringex::Unidecoder.in_yaml_file(encoded)}"
        flunk message
      end
    end
  end

  private def encode(codepoint : String) : String
    Stringex::Unidecoder.encode(codepoint)
  end

  private def which_yaml(codepoint : String) : String
    Stringex::Unidecoder.in_yaml_file(encode(codepoint))
  end
end
