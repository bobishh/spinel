# A method an object defines over one Enumerable gives its class, with an
# optional argument or a rest: the object's copy, which has no singleton
# methods, answers Enumerable's, as another object of the class does.
class Box
  include Enumerable
  def each
    yield 2
    yield 1
    self
  end
end
o = Box.new
def o.sort_by(x = 1) = x
def o.map(x = 1) = [:own, x]
def o.select(x = 1, &b) = b ? b.call(x) : x
def o.first(x = 1) = -x
def o.inject(a = nil, b = nil) = [a, b]
def o.include?(x, y = 0) = :own
def o.reject(*x) = x
def o.to_a(*x) = x
p o.sort_by, o.sort_by(3), o.dup.sort_by { |x| x }
p o.map, o.map(4), o.dup.map { |x| x + 1 }
p o.select, o.select(5) { |x| x * 2 }, o.dup.select { |x| x > 1 }
p o.first, o.first(2), o.dup.first, o.dup.first(1)
p o.inject, o.inject(1), o.dup.inject(10, :+), o.dup.inject { |x, y| x * y }
p o.include?(1), o.dup.include?(1), o.dup.include?(5)
p o.reject, o.reject(1, 2), o.dup.reject { |x| x > 1 }
p o.to_a(1), o.dup.to_a
d = o.dup
p d.sort_by { |x| -x }, d.map { |x| x }, Box.new.map { |x| x }
p o.clone.sort_by(6), o.clone.first
