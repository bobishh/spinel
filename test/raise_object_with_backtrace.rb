# `raise e, m, bt` of an exception object sets the backtrace given on the
# exception it raises, as of a class: e typed by its class, taken by a rescue,
# or boxed; and a set_backtrace of the program's own is the one called.
def t
  yield
rescue Exception => x
  p [x.class, x.message, x.is_a?(TypeError) ? nil : x.backtrace&.first, x.cause&.message]
end
class E < StandardError; end
class Own < StandardError
  def set_backtrace(b) = super(b.map { |l| "own " + l })
end
class Copy < StandardError
  def exception(m = nil) = Copy.new("copy of #{m}")
end
e = E.new("e")
t { raise e, "m", ["a:1", "b:2"] }
p e.backtrace, e.message
t { raise ArgumentError.new("x"), "m", ["a:2"], cause: e }
t { raise Own.new("o"), "m", ["a:3"] }
t { raise Own, "m", ["a:4"] }
t { raise Copy.new("c"), "m", ["a:5"] }
begin
  Integer("zz")
rescue => r
  t { raise r, "again", ["a:6"] }
end
[e, E, ArgumentError.new("q"), Own.new("w"), Own, 5, nil, "s", String].each do |v|
  t { raise v, "m", ["a:7"] }
end
t { raise e, "m", "a:8" }
def up(e) = raise(e, "up", caller_of)
def caller_of = ["c:1"]
t { up(e) }
t { up(RuntimeError.new("z")) }
n = 0
t { raise (n += 1; e), "#{n += 1}", ["#{n += 1}:1"] }
