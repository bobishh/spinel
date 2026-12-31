def check(f)
  begin
    line = (f.lineno = nil)
    p line
  rescue => e
    p e.class
  end
end

File.open(__FILE__, "r") { |f| check(f) }
