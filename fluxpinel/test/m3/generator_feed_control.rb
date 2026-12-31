def run(g)
  g.each_with_index { |v, i| return [v, i] }
end
log = []
g = Enumerator.new do |y|
  begin
    [y.yield(1), y.yield(2)]
  ensure
    log << :ensure
  end
end
p g.each_with_index { |x, i| next i + x }
p g.with_index(2) { |x, i| break [x, i] }
p run(g)
p g.next
g.feed(:external)
p g.with_index { |x, i| [x, i] }
p g.next
begin
  g.next
rescue StopIteration => e
  p e.result
end
p log
