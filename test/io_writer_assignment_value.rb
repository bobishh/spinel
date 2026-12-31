# The assignment yields the original value even when IO converts it.
def write_position(f, k)
  log = []
  p ((log << :receiver; f).lineno = (log << :value; 3.5))
  p log
  p f.lineno
  stream = [f, :other][k]
  p (stream.pos = 1.5)
  p f.pos
  begin
    p (stream.pos = nil)
  rescue TypeError
    puts "bad position"
  end
end

File.open(__FILE__, "r") { |f| write_position(f, ARGV.size) }
