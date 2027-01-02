# `raise e, m` raises what e.exception(m) answers where the class of e has an
# `exception` of its own: e typed by its class or a parent of it, boxed, or
# taken by a rescue; and a rescued value's own exception and set_backtrace run.
def t = (yield rescue "#{$!.class}: #{$!.message}")
class Num < StandardError
  attr_reader :n
  def initialize(m = "d", n = 0) = (super(m); @n = n)
  def exception(*a)
    print "[", a.size, "]"
    x = super
    x
  end
end
class Num2 < Num
  def exception(m = nil) = Num2.new("f:#{m}", 9)
end
def num(x, *a)
  a.empty? ? raise(x) : raise(x, a[0])
rescue Num => e
  p [e.class, e.message, e.n, e.equal?(x)]
end
num(Num.new("m", 3))
num(Num.new("m", 3), "q")
num(Num2.new("m", 3))
num(Num2.new("m", 3), "q")
begin; raise Num.new("lit", 4); rescue => e; p e.message, e.n; end
begin; raise Num2.new("lit", 4), "w"; rescue => e; p e.message, e.n; end
begin; raise Num.new("c", 5), "w", cause: nil; rescue => e; p e.message, e.cause; end

class NilE < StandardError
  def exception(*) = nil
end
class Arg < StandardError
  def exception(m = nil) = ArgumentError.new("other #{m}")
end
p t { raise NilE.new("m") }, t { raise Arg.new("m") }, t { raise Arg.new("m"), "x" }

class E < StandardError
  def exception(m = nil) = m ? super("own " + m) : self
end
class Other < StandardError; end
class Maker
  def exception(m = "none") = ArgumentError.new("made " + m)
end
def again(k)
  yield
rescue StandardError => e
  begin
    raise e, "q"
  rescue => x
    p [k, x.class, x.message, x.equal?(e)]
  end
end
again(1) { raise E, "a" }
again(2) { raise Other, "b" }
again(3) { Integer("zz") }
[E.new("i"), Other.new("j"), Maker.new, 5, E, Other, "s", nil].each do |v|
  begin
    raise v, "m"
  rescue => x
    p [x.class, x.message]
  end
  begin
    raise v
  rescue => x
    p [x.class, x.message]
  end
end

class P < StandardError; end
class Q < P
  def exception(m = "none") = super("F " + m)
  def set_backtrace(b) = super(["f:1"])
end
class R < Q; end
class S < P
  def exception(m = "none") = super("H " + m)
end
def mk(k) = k == 0 ? P.new("e") : k == 1 ? Q.new("f") : k == 2 ? R.new("g") : S.new("h")
def go(e)
  e.set_backtrace(["x:1"])
  p e.backtrace
  p e.exception("z").message
  begin; raise e, "q"; rescue => x; p [x.class, x.message]; end
  begin; raise e; rescue => x; p [x.class, x.message]; end
end
4.times { |k| go(mk(k)) }
