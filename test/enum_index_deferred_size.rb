# each_with_index forwards arguments to each only at the first pull.
# Its receiver, size and arguments remain observable before that pull.
def walk(h, arg)
  e = h.each_with_index(arg)
  p [e.size, e.inspect]
  h[:b] = 2
  p e.size
  begin
    e.next
  rescue ArgumentError => error
    p error.message
  end
  h.clear
  p e.size
end
walk({a: 1}, -5)

a = [1, "x"]
e = a.each_with_index(2, 3)
p [e.size, e.inspect]
a << 9
p e.size
begin
  e.each { |row, i| p :unexpected }
rescue ArgumentError => error
  p error.message
end

log = []
h = {a: 1}
e = (log << :receiver; h).each_with_index((log << :argument; h[:b] = 2))
p [log, e.size, e.inspect]
h.delete(:a)
p e.size
