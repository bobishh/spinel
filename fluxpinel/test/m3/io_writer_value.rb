# Assignment returns its operand. Calls by name use the IO method's result.
File.open(__FILE__) do |f|
  p(f.pos = 1.5)
  p f.pos, f.send(:pos=, 2.5), f.method(:pos=).call(3.5)
  p(f.lineno = 4.5)
  p f.lineno, f.send(:lineno=, 5.5), f.method(:lineno=).call(6.5), f.lineno
  begin
    f.send(:pos=, "bad")
  rescue TypeError => e
    p e.class
  end
  p f.pos
end
