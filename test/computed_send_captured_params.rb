# A method a computed-name send (or a Method object) reaches, whose parameters a lambda in it captures
class P
  def down(f)
    g = -> { f.call(1) }
    g.call
  end

  def rebind(f)
    g = ->(h) { f = h }
    old = f
    g.call(->(x) { x * 10 })
    [old.call(2), f.call(2)]
  end

  def opt(f = ->(x) { x - 1 }, n = f.call(5), g = -> { f.call(n) })
    f.call(n) + g.call
  end

  def key(f:, g: -> { f.call(7) })
    h = -> { [f.call(3), g.call] }
    h.call
  end

  def blk(f, &b)
    g = -> { b.call(f.call(1)) }
    g.call
  end

  def mix(i, d, s, a, h, y, r)
    g = -> { i += 1; d += 0.5; s += "!"; a += [i]; h = h.merge(k: i); y = y.to_s; r = (r.first..i) }
    g.call
    [i, d, s, a, h, y, r]
  end

  def maybe(i, d, s)
    g = -> { [i, d, s] }
    g.call
  end

  def self.cls(f)
    g = -> { f.call(4) }
    g.call
  end
end

w = "wn"
q = P.new
p q.public_send("do#{w}", ->(x) { x + 1 })
p q.send("rebi#{w[1]}d", ->(x) { x + 1 })
o = "opt#{w[0, 0]}"
p q.send(o), q.send(o, ->(x) { x + 1 }), q.send(o, ->(x) { x + 1 }, 9)
k = "key#{w[0, 0]}"
p q.send(k, f: ->(x) { x + 1 }), q.send(k, f: ->(x) { x + 1 }, g: -> { 0 })
p q.send("blk#{w[0, 0]}", ->(x) { x + 1 }) { |v| v * 100 }
p q.send("mix#{w[0, 0]}", 1, 1.5, "s", [1], { a: 1 }, :y, (1..2))
m = "maybe#{w[0, 0]}"
p q.send(m, 1, 2.5, "s"), q.send(m, nil, nil, nil)
p P.send("cls#{w[0, 0]}", ->(x) { x + 1 })
p q.method(:down).call(->(x) { x + 5 })
p q.method(:opt).call, q.method(:key).call(f: ->(x) { x + 5 })
p [->(x) { x + 1 }, ->(x) { x + 2 }].map(&q.method(:down))
p q.method(:maybe).unbind.bind(P.new).call(nil, 1.5, nil)
