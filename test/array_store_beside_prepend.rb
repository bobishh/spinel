# Array#prepend does not mix a module into a class. A later map on a
# boxed receiver still builds a fresh array that can hold an Integer.
class Row
  attr_accessor :items, :labels
end

prefix = "a"
text = +"b"
text.prepend(prefix)
items = [1]
items.prepend([2])
p text, items, [1].prepend(prefix)

other = Row.new
other.items = [5]
other.items.prepend(:foo)
row = Row.new
row.items = [:bar, 0]
row.labels = row.items.map { |x| x.inspect }
row.items = row.items + row.labels
row.labels << 0
p row.labels
p row.items
p other.items
