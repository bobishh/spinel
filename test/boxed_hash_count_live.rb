# count(item) on a boxed Hash compares each pair as the Hash holds it then.
class Touch
  def initialize(&act) = @act = act
  def ==(_)
    @act.call
    false
  end
end

def count_after(item, &act)
  h = {}
  h[Touch.new { act.call(h) }] = 1
  h[:mid] = 5
  h[:later] = 2
  x = [h, [1]][ARGV.size]
  p x.count(item)
  p h.size
rescue => e
  puts "#{e.class}: #{e.message}"
end

count_after([:later, 2]) { |h| h[:later] = 3 }
count_after([:later, 3]) { |h| h[:later] = 3 }
count_after([:later, 2]) { |h| h.delete(:mid) }
count_after([:later, 2]) { |h| h.delete(:later) }
count_after([:later, 2]) { |h| h[:new] = 1 }
x = [{a: 1, b: 2}, [1]][ARGV.size]
p x.count([:a, 1]), x.count([:a, 2]), x.count(1)
