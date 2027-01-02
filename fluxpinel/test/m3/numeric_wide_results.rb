# Word operands can produce results that need promotion.
[9007199254740991, -9223372036854775808].each do |i|
  begin
    p i.abs, i.magnitude, i.abs2
  rescue RangeError => e
    p e.message
  end
end
[1e-308, 1e19, Float::INFINITY].each do |x|
  begin
    p x.numerator, x.denominator
  rescue RangeError => e
    p e.message
  end
end
[1e19, -1e19].each do |x|
  begin
    p x.round(0, half: :down), x.round(half: :even)
  rescue RangeError => e
    p e.message
  end
end
