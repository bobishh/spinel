# The product reads each factor on demand and closes a stopped Hash walk.
h = {a: 1, b: 2}
pdt = Enumerator.product(h.each)
p pdt.take(1)
h[:c] = 3
p h.size
a = [1]
prod = Enumerator::Product.new(a, [:x, :y])
a << 2
p prod.class, prod.inspect, prod.size, prod.each.size, prod.to_a
p prod.each { |t| break t }, prod.rewind.equal?(prod)
p Enumerator.product.to_a, Enumerator.product([1], []).size
p Enumerator.product([1,2], (3..)).take(3)
p Enumerator.product([1], [2, 3]) { |x,y| p [x,y] }
p Enumerator.product([1, 2]) { |x| break x }
begin
  Enumerator.product(nil).to_a
rescue NoMethodError => e
  p e.name
end
begin
  Enumerator.product(foo: 1)
rescue ArgumentError => e
  p e.message
end
