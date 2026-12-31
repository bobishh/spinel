# Assignment always yields the operand. A direct method call instead
# returns the converted position or the original line number.
def safe_write(io, value)
  log = []
  p(io&.pos = (log << :position; value))
  p(io&.lineno = (log << :line; value))
  p log
end

# The builtin and a user-defined writer can share a call site.
class Writer
  def pos=(value)
    [:position, value]
  end

  def lineno=(value)
    [:line, value]
  end
end

def call_writers(target)
  p target.method(:pos=).call(1.5)
  p target.method(:lineno=).call(1.5)
  p target.send(:lineno=, 1.5)
end

File.open(__FILE__, "r") do |io|
  value = 1.5
  p io.method(:pos=).call(value)
  p io.send(:pos=, value)
  p(io.pos = value)
  p io.method(:lineno=).call(value)
  p io.send(:lineno=, value)
  p io.method(:lineno=).call(value) { raise "unexpected yield" }
  p(io.lineno = value)
  safe_write(io, 2.5)
  p [io.pos, io.lineno]
  call_writers(io)
end
safe_write(nil, 3.5)
call_writers(Writer.new)
