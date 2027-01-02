# A block walk starts at the beginning and leaves the external cursor alone.
a = [1, 2, 3]
e = a.each
p e.peek
p e.map { |v| a[1] = 9; v }
p e.next, e.next
p a.each_with_index.map { |v, i| a.pop if i == 0; [v, i] }
p a.map.with_index(3) { |v, i| a[1] = 7; [v, i] }

# Stored Hash walks read later values and skip deleted keys.
h = { a: 1, b: 2, c: 3 }
h.collect.each_slice(1) { |s| p s; h[:b] = 8 }
p h.each_with_index.map { |pair, i| h[:c] = 9; [pair, i] }
p h.each_pair.map { |pair| h.delete(:b); pair }
p h.each_value.with_index.map { |v, i| h[:c] = 10; [v, i] }

# Insertion is forbidden only during the walk, including a paused #next.
begin
  h.map.map { h[:x] = 4 }
rescue RuntimeError => error
  p error.message
end
h.each.map { break }
h[:d] = 5
e = h.each
p e.next
begin
  h[:y] = 6
rescue RuntimeError => error
  p error.message
end
loop { e.next }
h[:e] = 7
p h
