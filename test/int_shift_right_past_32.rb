# A right shift by 32 and more, which is past the word where an Integer has 32 bits.
def high(n) = n >> 32
def top(n) = n >> 63
p high(5), high(-5), high(0), top(7), top(-7)
v = [1 << 20, "s"][0]
p v >> 32, -v >> 40
x = 1_000_000
x >>= 32
p x
p 12345 >> 31, -12345 >> 31
@y = 4
@y >>= 34
a = [9]
a[0] >>= 35
$g = -7
$g >>= 36
h = { a: 1 }
h[:a] >>= 40
p @y, a, $g, h
class Acc
  attr_accessor :v
  def initialize = @v = -5
end
q = Acc.new
q.v >>= 38
p q.v
w = 3
p [1, 2, 3].map { |i| (i * w) >> 33 }
