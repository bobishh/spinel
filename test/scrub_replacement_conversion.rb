# Evaluate the argument once. Convert it only if the receiver needs a scan.
class Replacement
  def to_str
    puts "convert"
    "?"
  end
end

def replacement
  puts "argument"
  Replacement.new
end

def check(s)
  p s.scrub(replacement).bytes
rescue => e
  p e.class
end

def run(k)
  begin
    p "valid".scrub(1)
  rescue => e
    p e.class
  end
  begin
    s = +"é"
    p s.scrub!(:bad).equal?(s)
    p s
  rescue => e
    p e.class
  end
  begin
    boxed = ["ok", 1][k]
    p boxed.scrub(7)
  rescue => e
    p e.class
  end
  check("a")
  check("\x80")
  check(["61"].pack("H*").force_encoding("UTF-8"))
  p "\x80".scrub(nil).bytes
  begin
    p "\x80".scrub(7)
  rescue => e
    p e.class
  end
end
run(ARGV.size)
