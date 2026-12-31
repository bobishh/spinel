# spinel: int64
# A mixed Range must preserve the exact value and class of the bound.
def limit(x, endpoint)
  p x.clamp(0.0..endpoint)
  p x.clamp(endpoint..1.0e18)
end
limit(7, 3)
limit(9007199254740994, 9007199254740993)
limit(9007199254740992, 9007199254740993)
limit(9007199254740993, 9007199254740992)
limit(9007199254740993, 9007199254740993)
p 5.0.clamp(0.5..3)
p 0.5.clamp(2..3.0)
