e = Enumerator.new { |y| y.yield([1,2]); y.yield(3,4); y.yield; y.yield(9) }
p e.find { |*x| p x; false }
p e.detect { |x| p x; x == [3,4] }
p e.find_index { |*x| p x; false }
