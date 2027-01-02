a = [2, 3, 4, 5]
p(a.keep_if do |n|
  p a.dup
  break :done if n == 4
  n.odd?
end)
p a
begin
  a.delete_if do |n|
    raise "stop" if n == 5
    n.odd?
  end
rescue RuntimeError
  p a
end
p a.select! { true }
p a.reject! { |n| n == 4 }
p a.keep_if { false }.equal?(a)
p a
s = "abc".chars
s.filter! { |c| break if c == "c"; c == "b" }
p s
begin
  [1, 2, 3].each_slice(3) { |b| b.select! { |n| b.freeze; break if n == 2; false } }
rescue FrozenError => e
  p e.receiver
end
