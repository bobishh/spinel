# A boxed String's chars, bytes, lines, codepoints, grapheme_clusters and scan run their block beside a class with its
# own methods of the names, and the class's methods may yield several values to a block handed on
class Own
  def chars(*a) = give(a) { |*v| yield(*v) if block_given? }
  def give(a) = (yield 1, 2; [a])
  def bytes(*a) = [a, block_given?]
  def lines(*a) = (yield 1, 2 if block_given?; [a, block_given?])
  def codepoints(*a) = [a, block_given?]
  def grapheme_clusters(*a) = [a, block_given?]
  def scan(*a) = (yield 1, 2 if block_given?; [a, block_given?])
  def each_char(*a) = (yield 1, 2 if block_given?; [a, block_given?])
  def split(*a) = (yield 1, 2 if block_given?; [a, block_given?])
  def gsub(*a) = (yield 1, 2 if block_given?; [a, block_given?])
end
def lit(r)
  s = []
  s << r.chars { |x, y| s << [x, y] } << r.bytes { |x| s << x } << r.lines { |x, y = 4, *z| s << [x, y, z] }
  s << r.codepoints { |x| s << x } << r.grapheme_clusters { |x| s << x } << r.scan(/./) { |x, y| s << [x, y] }
  s.map { |e| Own === e ? :own : e }
end
def chars(r, &b) = r.chars(&b)
def bytes(r, &b) = r.bytes(&b)
def lines(r, &b) = r.lines(&b)
def codepoints(r, &b) = r.codepoints(&b)
def clusters(r, &b) = r.grapheme_clusters(&b)
def scan(r, &b) = r.scan(/./, &b)
def scan2(r, q, &) = r.scan(q, &)
def each_char(r, &b) = r.each_char(&b)
def split(r, &b) = r.split("-", &b)
def gsub(r, &b) = r.gsub(/a/, &b)
[+"a-b\nc", Own.new].each do |r|
  p lit(r)
  p chars(r) { |x, y| p [x, y] }, bytes(r) { |x, y| p [x, y] }, lines(r) { |x, y| p [x, y] }
  p codepoints(r) { |x, y| p [x, y] }, clusters(r) { |x, y| p [x, y] }, scan(r) { |x, y| p [x, y] }
  p each_char(r) { |x, y| p [x, y] }, split(r) { |x, y| p [x, y] }, gsub(r) { |x, y| p [x, y]; "q" }
  p scan2(r, "a") { |x, y| p [x, y] }, scan2(r, /(.)-(.)/) { |x, y| p [x, y] }
  p bytes(r), lines(r), codepoints(r), clusters(r), scan(r), scan2(r, /b/)
end
p chars(+"a-b")

# a callable that only the run knows, nil among them
def chars_of(r, b) = r.chars(&b)
def scan_of(r, q, b) = r.scan(q, &b)
[+"a-b", Own.new].each do |r|
  p chars_of(r, ->(*x) { p x })
  p scan_of(r, /(.)(.)?/, proc { |a, b| p [a, b] }), scan_of(r, "a", nil), scan_of(r, "a", ->(*x) { p x })
end
p chars_of(+"a-b", nil)
begin
  scan_of(+"a", 3, ->(x) { p x })
rescue TypeError => e
  p e.class
end

# leaving the walk, and changing the String in it
def first_big(r) = r.codepoints { |x| return x if x != 97 }
p first_big([+"ab", Own.new][0]), first_big([+"ab", Own.new][1])
def broken(r) = r.chars { |x| break x * 2 if x == "b" }
p broken([+"abc", Own.new][0])
def grown(r) = r.bytes { |x| r << "c" if r.size < 5; p x }
p grown([+"ab", Own.new][0])
def narrowed(r, &b) = (case r when String then r.lines(&b) when Own then r.bytes(&b) end)
p narrowed([+"a\nb", Own.new][0]), narrowed([+"a\nb", Own.new][0]) { |x| p x }, narrowed([+"a\nb", Own.new][1])
