# A Hash filter returns a Hash. Slices and windows read the changed source.
h = { a: 1, b: 2 }
walks = [h.filter, h.select, h.reject]
slices = h.each_slice(2)
windows = h.each_cons(2)
h[:c] = 3
walks.each { |e| p [e.size, e.each { |k, v| v.odd? }] }
p [slices.size, slices.to_a, windows.size, windows.to_a]

# each_with_index forwards arguments to each only when iteration starts.
[[1, 2], { a: 1, b: 2 }].each do |src|
  begin
    e = src.each_with_index(3)
    p e.size
    src.clear
    p e.size
    e.next
  rescue StandardError => err
    p err.class
  end
end
