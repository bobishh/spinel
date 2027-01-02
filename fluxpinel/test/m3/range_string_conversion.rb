# A String range asks its argument for to_str once for inclusion.
class Letter
  attr_reader :calls
  def initialize(text)
    @text = text
    @calls = 0
  end

  def to_str
    @calls += 1
    @text
  end
end

value = Letter.new("b")
p [("a".."c").include?(value), value.calls]
p [("a"..."b").member?(value), value.calls]
p [(:a..:c).include?(value), value.calls]
p [("a".."c").include?(Letter.new(nil)), ("a".."c").include?(Object.new)]
begin
  p ("a".."c").include?(Letter.new(1))
rescue TypeError => e
  p e.class
end
begin
  ("a"..).member?(value)
rescue TypeError => e
  p [e.class, value.calls]
end
