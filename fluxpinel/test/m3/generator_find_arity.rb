e = Enumerator.new { |y| y.yield([1,2]); y.yield(3,4); y.yield; y.yield(9) }
p e.find { |*x| p x; false }
p e.detect { |x| p x; x == [3,4] }
p e.find_index { |*x| p x; false }

# The entry captured alongside an index or memo is a normal Array.
many = Enumerator.new { |y| y.yield(4, 5) }
many.with_index { |v, i| p [[v].map { |x| x }, i] }
many.each_with_object(:memo) { |v, m| p [[v].map { |x| x }, m] }
