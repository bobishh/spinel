# Hash enumerators read entries when walked, including after a clear.
h = {a: 1}
slices = h.each_slice(2)
windows = h.each_cons(2)
entries = h.each_entry
reverse = h.reverse_each
selected = h.select
filtered = h.filter
rejected = h.reject
h[:b] = 2
p [slices.size, slices.to_a, windows.size, windows.to_a]
p [entries.to_a, reverse.next, reverse.to_a]
p selected.with_index { |pair, i| i == 1 }
p filtered.each { |k, v| v == 2 }
p selected.each { |key| key == :a }
p h.find_all.each { |k, v| v == 2 }
p rejected.each { |k, v| v == 2 }
h.clear
p [slices.size, windows.to_a, selected.each { true }]
begin
  h.each_slice(0)
rescue ArgumentError => e
  p e.message
end
