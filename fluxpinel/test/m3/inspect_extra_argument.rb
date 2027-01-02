# Integer accepts a radix, String and Symbol accept no positional argument.
class Base
  def to_int
    puts "converted"
    16
  end
end
["s", :sym, 255].each do |receiver|
  begin
    p receiver.inspect(Base.new)
  rescue ArgumentError => error
    p error.message
  end
end
p "s".inspect, :sym.inspect
