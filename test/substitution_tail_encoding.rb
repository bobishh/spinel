# The unmatched tail belongs to the subject, even at a nonzero offset.
def probe(s, replacement)
  p s.gsub(/x/) { replacement }.encoding.name
  p s.sub(/x/) { replacement }.encoding.name
  p s.gsub(/(?=x)/) { replacement }.encoding.name
rescue Encoding::CompatibilityError
  puts "incompatible"
end

probe("\xffx\xff".b, "x")
probe("xx".b, "é")
probe("ax".b, "é")
probe("x\xff".b, "é")
probe("éx", "x")
probe("xé", "\xff".b)
p "\xffx\xff".b.gsub(/x/) { |part| part }.bytes
