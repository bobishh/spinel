def fill(k)
  r = [nil, [+"a", +"b"]][k]
  value = Complex(1, 1)
  start = [value, 1][k]
  begin
    p r.fill(value, start, value)
  rescue => e
    p e.class
  end
  p r
end

fill(ARGV.size)
fill(ARGV.size + 1)
