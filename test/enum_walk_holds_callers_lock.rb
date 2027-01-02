# A walk of an Enumerator (to_a, each, map, find) runs on its caller's Fiber: a Mutex or a Monitor the caller holds is
# held inside it, and one the walk takes is held by the caller's block. Only #next runs on a Fiber of its own.
require "monitor"

def answer
  yield
rescue ThreadError, FiberError => e
  "#{e.class}: #{e.message}"
end

M = Monitor.new
L = Mutex.new

e = Enumerator.new { |y| M.synchronize { y << 1; y << 2 } }
p M.synchronize { e.to_a }
p M.synchronize { e.map { |v| v * 2 } }
M.synchronize { e.each { |v| p [v, M.mon_owned?] } }
p M.synchronize { e.each_with_index.to_a }
p M.synchronize { e.lazy.map { |v| v + 1 }.to_a }
p M.synchronize { e.first }
p M.mon_locked?

o = Enumerator.new { |y| y << L.owned? }
p L.synchronize { o.to_a }
p o.to_a
p L.synchronize { o.next }
p answer { M.synchronize { e.next } }
p answer { L.synchronize { Enumerator.new { |y| L.lock; y << 1 }.to_a } }
p L.locked?

# a walk in a walk, and one in a Fiber of the program's
n = Enumerator.new { |y| o.each { |v| y << [v, L.owned?] } }
p L.synchronize { n.to_a }
p L.synchronize { Fiber.new { n.to_a }.resume }
p Fiber.new { L.synchronize { n.to_a } }.resume
p L.synchronize { Enumerator.new { |y| y << o.rewind.next << L.owned? }.to_a }
x = Enumerator.new { |y| y << o.to_a.first << L.owned? }
p L.synchronize { [x.next, x.next] }

# the lock the walk takes is the block's too, and is given back when the walk ends, is left or raises
h = Enumerator.new { |y| L.synchronize { y << 1; y << 2 } }
h.each { |v| p [v, L.owned?] }
p L.locked?
p h.each { |v| break v if L.owned? }
p L.locked?
p answer { h.each { |v| raise ThreadError, "out #{L.owned?}" } }
p L.locked?
p catch(:t) { h.each { |v| throw :t, L.owned? } }
p L.locked?
p h.find { |v| v == 2 }, L.locked?

# taken by the walk and released by the block
u = Enumerator.new { |y| L.lock; y << 1; y << L.owned? }
u.each { |v| p v; L.unlock if L.owned? }
p L.locked?

# waiting inside a walk gives the caller's lock back
c = ConditionVariable.new
ready = false
w = Enumerator.new { |y| c.wait(L) until ready; y << L.owned? }
t = Thread.new { L.synchronize { ready = true; c.signal } }
p L.synchronize { w.to_a }
t.join
