# Convert both arguments once before removing characters, even with a block.
class SpanIndex
  def initialize(n)
    @n = n
  end

  def to_int
    p @n
    @n
  end
end

s = +"aébc"
p s.slice!(SpanIndex.new(1), SpanIndex.new(2)), s
p s.slice!(0, 1.5), s
[nil, []].each do |length|
  begin
    p s.slice!(8, length) { raise "unused block" }
  rescue StandardError => e
    p e.class, s
  end
end
p s.slice!(/(b)/, 1), s
