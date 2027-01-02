# The block sees the same probes in the same order as CRuby.
def probes(range, &block)
  log = []
  found = range.bsearch do |*args|
    log << args
    block.call(args[0])
  end
  p [found, log]
end

probes(8..15) { |n| n >= 8 }
probes(0...8) { |n| 4 <=> n }
probes(-6..1) { |n| n >= -3 }
probes(-4..3) { |n| n }
probes(2..1) { true }
probes(2..2) { false }
probes(1..8) { nil }
probes(10..17) { |n| 15.0 - n }
probes(2**62..(2**62 + 7)) { |n| n > 2**62 }
probes(1..) { |n| n >= 20 }
probes(..10) { |n| 7 <=> n }
probes(...10) { |n| n >= -20 }
p (1..10).bsearch { |n| break n }
begin
  (1..10).bsearch { :invalid }
rescue TypeError => e
  p e.class
end
[("x"..."x"), ("a".."c"), (:a..:d), (.."f"), ("a"..)].each do |range|
  begin
    p range.bsearch { |value| true }
  rescue TypeError => e
    p [e.class, e.message]
  end
end
