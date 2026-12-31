# Joining a binary string establishes the result's coderange.
def check_join(x)
  p x.scrub(1).bytes
rescue TypeError
  p :unchecked
end

s = ["80"].pack("H*")
check_join(s)
check_join([s].join)
check_join([s, 1].join)
check_join([[s]].join)
check_join([1, 2].join(s))
check_join(s)
check_join([1].join)
check_join([1, 2].join)
check_join(["a", 1].join)
check_join([1, s].join)
check_join([s, s].join)
check_join(["abc", "def"].join)
