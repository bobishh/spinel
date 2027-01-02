# with_index yields the element and offset separately even when the
# Enumerator came from a mixed list.
e = [[3, 4].each, :other][ARGV.size]
e.with_index(-2) { |*args| p args }
e.with_index(9) { |item, *tail| p [item, tail] }
e.with_index { |*head, i| p [head, i] }
e.with_index { |x, i| p [x, i] }
