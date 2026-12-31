# A stored walk reads the next item after the block changes the collection.
a = [1, 2]
e = a.each_with_index
p e.next
p e.map { |v, i| a[1] = 9 if i == 0; [v, i] }
p e.next
p e.map { |v, i| a.pop if i == 0; [v, i] }

def indexed(map, offset)
  a = [1, 2]
  e = map ? a.map : a.each
  p e.peek
  seen = []
  result = e.with_index(offset) do |v, i|
    a[1] = 9 if i == offset
    seen << [v, i]
    v * 2
  end
  p [seen, result, result.equal?(a), e.next]
end
indexed(true, -2)
indexed(false, 3)

def pairs(first)
  a = [1, 2]
  e = case first
      when true then a.each_with_index
      else [3, 4].each_with_index
      end
  p e.map { |v, i| a[1] = 8 if i == 0; [v, i] }
  p e.with_index { |x, i| a[1] = 10 if i == 0; p x }
end
pairs(true)

def optional_walk(op)
  a = [1, 2]
  e = case op
      when 1 then a.each_with_index
      when 2 then a.each
      when 3 then a.map
      end
  p e.peek
  p e.map { |v, i| a[1] = 7; [v, i] }
  p e.next
end
optional_walk(1)
optional_walk(2)
optional_walk(3)

a = [1, 2]
e = a.collect
p e.map { |v| a[1] = 9 if v == 1; v }
p e.with_index { |v, i| a << 3 if i == 0; next if i == 1; v + i }
a.clear
p e.with_index { |v, i| v }

h = {a: 1, b: 2}
m = h.map
p m.map { |pair| h[:b] = 7 if pair.first == :a; pair }
p h.collect.map { |k, v| h.delete(:b) if k == :a; [k, v] }

def insert(op)
  h = {0 => 1, 1 => 2}
  e = case op
      when 1 then h.map
      when 2 then h.each
      when 3 then h.each_pair
      end
  begin
    p e.map { |pair| h[2] = 4; pair }
  rescue StandardError => error
    p error.class
  end
  p h
  h[2] = 5
  p h
end
insert(1)
insert(2)
insert(3)
insert(4)
