# Validate the pair before the enumerator visits another element.
def pairs(bad)
  seen = []
  h = [1, 2, 3].each.to_h do |x|
    seen << x
    x == bad ? [x] : [x % 2, x]
  end
  p h, seen
rescue ArgumentError => e
  p e.message, seen
end
pairs(2)
pairs(0)
