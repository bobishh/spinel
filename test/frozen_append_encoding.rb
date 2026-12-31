def append(s, value)
  s << value
rescue => e
  p e.class
end
def concat(s, value)
  s.concat(value)
rescue => e
  p e.class
end
x = "é".b.freeze
append(x, "é")
append(x, "x")
append("é".freeze, "é".b)
concat(x, "é")
begin
  x << "é"
rescue => e
  p e.class
end
p x.bytes
box = [x, 1][ARGV.size]
begin
  box << "é"
rescue => e
  p e.class
end
begin
  x.concat("é") << "é"
rescue => e
  p e.class
end
