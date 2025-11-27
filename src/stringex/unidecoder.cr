require "yaml"
require "./localization"

module Stringex
  module Unidecoder
    extend self

    UNIDECODER_DATA_PATH = File.join(__DIR__, "unidecoder_data")

    @@codepoints = Hash(String, Array(String)).new

    def decode(string : String) : String
      String.build do |io|
        string.each_char do |char|
          io << decoded(char)
        end
      end
    end

    def encode(codepoint : String) : String
      code = codepoint.to_i(16)
      code.chr.to_s
    end

    def get_codepoint(character : String) : String
      char = character[0]
      "%04x" % char.ord
    end

    def in_yaml_file(character : String) : String
      unpacked = character[0].ord
      "#{code_group(unpacked)}.yml (line #{grouped_point(unpacked) + 2})"
    end

    private def decoded(character : Char) : String
      char_str = character.to_s
      localized(char_str) || from_yaml(character)
    end

    private def localized(character : String) : String?
      Localization.translate(Localization::Scopes::TRANSLITERATIONS, character)
    end

    private def from_yaml(character : Char) : String
      return character.to_s unless character.ord > 128

      unpacked = character.ord
      group = code_group(unpacked)
      point = grouped_point(unpacked)

      load_codepoints(group) unless @@codepoints.has_key?(group)

      if data = @@codepoints[group]?
        data[point]? || "?"
      else
        "?"
      end
    rescue
      "?"
    end

    private def load_codepoints(group : String)
      path = File.join(UNIDECODER_DATA_PATH, "#{group}.yml")
      if File.exists?(path)
        @@codepoints[group] = Array(String).from_yaml(File.read(path))
      else
        @@codepoints[group] = Array(String).new(256, "")
      end
    end

    private def code_group(unpacked_character : Int32) : String
      "x%02x" % (unpacked_character >> 8)
    end

    private def grouped_point(unpacked_character : Int32) : Int32
      unpacked_character & 255
    end
  end
end
