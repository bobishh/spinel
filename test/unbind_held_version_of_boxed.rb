# A Method taken of a boxed receiver and unbound holds the definition live when
# it was taken, whatever redefines the method later: unbound where it is made,
# through a local, and bound again.
class P
  def s(n = 1) = [:p, n]
end
class R
  def s(n = 2) = [:r, n]
end
class Q
  def s(n = 3) = [:q, n]
end
def both(o)
  m = o.method(:s)
  u = m.unbind
  [m, u.bind(o), m.owner, u.name, u.arity]
end
def unbound(o) = o.method(:s).unbind
def rebound(o) = o.method(:s).unbind.bind(o)
def other(o, x)
  u = o.method(:s).unbind
  u.bind(x)
end
def called(o, n) = o.method(:s).unbind.bind_call(o, n)
def message
  yield
rescue TypeError, NameError => e
  [e.class, e.message]
end
all = [P.new, R.new, Q.new]
a = all.map { |o| both(o) }
b = all.map { |o| unbound(o) }
c = all.map { |o| rebound(o) }
d = other(P.new, P.new)
p message { other(P.new, R.new) }
p message { unbound(3) }
p all.map { |o| called(o, 7) }
class P
  def s(n = 4) = [:p2, n]
end
class R
  def s(n = 5) = [:r2, n]
end
a.each { |m, u, o, n, k| p m.call, u.call(9), o, n, k }
p b[0].bind(P.new).call, b[1].bind_call(R.new, 8), b[2].bind(Q.new).call
p c.map(&:call), d.call
p all.map { |o| called(o, 7) }, all.map { |o| rebound(o).call }
p unbound(P.new) == unbound(P.new), b[0] == unbound(P.new)
