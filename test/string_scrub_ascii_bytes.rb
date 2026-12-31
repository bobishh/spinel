# US-ASCII treats every high byte as a separate invalid character.
def scrub_ascii(s)
  p [s.scrub.bytes, s.scrub.encoding.name]
  p [s.scrub("X").bytes, s.scrub("X").encoding.name]
  seen = []
  out = s.scrub { |c| seen << [c.bytes, c.encoding.name]; "!" }
  p [out.bytes, out.encoding.name, seen, s.valid_encoding?]
  begin
    p s.scrub("é").bytes
  rescue Encoding::CompatibilityError => e
    p e.message
  end
  begin
    p s.scrub { "é" }.bytes
  rescue Encoding::CompatibilityError => e
    p e.message
  end
end

scrub_ascii("\x80\x00\xc3\xa9a".dup.force_encoding("US-ASCII"))
scrub_ascii("abc".dup.force_encoding("US-ASCII"))
scrub_ascii("".dup.force_encoding("US-ASCII"))
