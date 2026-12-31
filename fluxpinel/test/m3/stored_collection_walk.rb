# A saved Enumerator walks the source that the preceding yield left it.
a = [1, 2]
e = a.each_with_index
p e.map { |v| a[1] = 8; v }
p e.map { |*row| a[1] = 9; row }
p e.with_index(5) { |row, i| a.pop if i == 5; p [row, i] }
a << 2
p a.map.with_index { |v, i| a[1] = 7; v + i }

h = {a: 1, b: 2}
p h.each_value.map { |v| h[:b] = 3; v }
p h.each_key.map { |k| h.delete(:b); k }
h[:b] = 4
p h.each_with_index.map { |pair, i| h[:b] = 5; [pair, i] }
p h.collect.map { |pair| h[:b] = 6; pair }
begin
  h.map.map { |pair| h[:c] = 7 }
rescue RuntimeError => err
  p err.class
end
h[:c] = 8
p h.each_pair.map { break :done }
h[:d] = 9
p h

deferred = h.each_with_index(1)
p deferred.size
begin
  deferred.next
rescue ArgumentError => err
  p err.message
end
p h.each.with_index(nil).map { |pair, i| [i, pair] }
p a.collect.with_index(nil) { |v, i| v + i }
