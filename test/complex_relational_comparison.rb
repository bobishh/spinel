def compare(k)
  x = k == 0 ? nil : 7
  z = Complex(1, 1)
  begin
    p x < (puts "rhs"; z)
  rescue => e
    p e.class
    puts e.message
  end
  begin
    p 2.5 >= z
  rescue => e
    p e.class
    puts e.message
  end
  begin
    p [5, 2.5][k] <= [z, 3][k]
  rescue => e
    p e.class
    puts e.message
  end
  begin
    x.upto((puts "upper"; z)) { |i| p i }
  rescue => e
    p e.class
    puts e.message
  end
  begin
    x.downto((puts "lower"; z)) { |i| p i }
  rescue => e
    p e.class
    puts e.message
  end
end

compare(ARGV.size)
compare(ARGV.size + 1)

def boxed_limit(k)
  z = [Complex(2, 1), 2][k]
  begin
    1.upto(z) { |i| p i }
  rescue => e
    p e.class
    puts e.message
  end
  begin
    p 1 < Complex(2, 0)
  rescue NoMethodError => e
    p e.receiver
    p e.args
  end
end

boxed_limit(ARGV.size)
boxed_limit(ARGV.size + 1)
