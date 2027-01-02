# A subclass's words over a protected method it inherits take effect one after
# another: open to a caller of the superclass until the first word, to every
# caller once public, and to the subclass's own once protected again.
def t
  yield
rescue NoMethodError => e
  e.message
end
class S
  protected def three = 3
  protected def four(n) = n + 1
  def peek(o) = o.three
  def sum(o) = o.four(1) + o.three
end
class T < S
  def look(o) = o.three
end
class U < T; end
class Q
  def ask(o) = o.three
end
def main_asks(v) = t { v.three }
def plain(v)
  v.four(5)
rescue NoMethodError => e
  e.message
end
def all
  p t { S.new.peek(T.new) }, t { T.new.look(S.new) }, t { U.new.look(T.new) }, t { S.new.sum(T.new) }
  p t { Q.new.ask(T.new) }, t { Q.new.ask(S.new) }, t { Q.new.ask(U.new) }
  p main_asks(S.new), main_asks(T.new), main_asks(U.new), plain(S.new), plain(T.new)
  p t { T.new.three }, t { T.new.public_send(:three) }, t { S.new.public_send(:three) }
end
all
class T
  public :three
end
all
class T
  protected :three
end
all
class T
  public :three
end
all
