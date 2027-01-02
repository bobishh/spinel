# split on whitespace gives the fields the encoding of the String
s = "a \xFF  b ".b
[s.split(" "), s.split(" ", -1), s.split(" ", 2), s.split(nil), s.split(nil, -1), s.split].each do |parts|
  p parts.map { |x| [x.bytes, x.encoding == Encoding::BINARY, x.valid_encoding?] }
end
p "a b ".split(" ", -1).map { |x| x.encoding == Encoding::UTF_8 }
p "".encoding == Encoding::UTF_8
p "\x00a \tb".b.split(" ").map { |x| [x.bytes, x.encoding == Encoding::BINARY] }
p " a ".b.split(" ", 1).first.encoding == Encoding::BINARY
# A nonzero limit retains the trailing field, even with no words.
p " \f".b.split(" ", -1).map { |s| [s.bytes, s.encoding.name] }
p "   ".split(nil, 3)
p " a b  ".split(" ", 3)
p " a b  ".split(nil, 0)
p " a b  ".split(" ", 2)
p "x \0foo".split(" \0"), "x \0foo".split(" \0", 3)
p "".split(nil, -1), " ".split(" ", 1)
p "\xff".split(nil, 1).first.bytes
begin
  p "\xff".split(nil, 2)
rescue ArgumentError => e
  p e.message
end
begin
  p "a b".split(" ", 1 << 31)
rescue RangeError => e
  p e.message
end
