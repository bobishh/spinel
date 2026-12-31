# The first string sets the encoding even when empty. A non-string starts in US-ASCII.
def show_join(a, sep)
  r = a.join(sep)
  p [r.bytes, r.encoding.name, r.valid_encoding?]
rescue Encoding::CompatibilityError
  puts "incompatible"
end
p ["".b].join.encoding.name
p ["", "x".b].join.encoding.name
p ["".b, "x"].join.encoding.name
bad = (+"\xff").force_encoding("US-ASCII")
show_join([], "é")
show_join([nil, "x".b], "a".b)
show_join([1, 2], "a".b)
show_join([nil, "x".b], "é")
show_join([["a".b], 1], "")
show_join(["".b, "x", 1], "")
show_join([bad, 1], "é")
show_join(["é", bad], "")
show_join(["a".b, 1, "é"], "")
