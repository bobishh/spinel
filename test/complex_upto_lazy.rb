# A blockless Integer walk defers the comparison until iteration or size.
def check(limit)
  begin
    e = 1.upto(limit)
    p :created
    p e.next
  rescue => error
    p error.class
    puts error.message
  end
  begin
    d = 2.downto(limit)
    p :created
    p d.size
  rescue => error
    p error.class
    puts error.message
  end
end

check(Complex(1, 0))
check(1)
check("x")

begin
  e = 3.downto(Complex(2, 1))
  p :created
  p e.first
rescue => error
  p error.class
  puts error.message
end
