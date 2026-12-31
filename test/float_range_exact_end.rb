# spinel: int64
# A Float beginning does not change the class or precision of the upper bound.
def check_end(bound)
  r = 0.5..bound
  p [r.end, r.last, r.max]
  p r.inspect
  p (bound + 1).clamp(r)
  p r.cover?(bound)
  p r.cover?(bound + 1)
end

check_end(3)
check_end(9007199254740993)
check_end(9007199254740995)
