# Evaluate all operands, then reject extra arguments before yielding or mutating.
h = { a: 1 }.freeze
def extra
  puts "argument"
  7
end
[
  -> { h.transform_values(extra) { puts "yield" } },
  -> { h.transform_values!(extra, extra) { puts "yield" } },
  -> { h.transform_values(extra) },
  -> { h.transform_values!(extra) },
  -> { h.transform_keys!(extra, extra) { puts "yield" } },
].each do |call|
  begin
    call.call
  rescue ArgumentError => error
    p error.message
  end
end
p h, h.transform_values.size, h.transform_values { |v| v + 1 }
