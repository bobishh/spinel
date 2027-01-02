# spinel: int64
# CRuby advances a negative Bignum to the next multiple even when
# the low digits are all zero. Its ceil leaves that multiple alone.
a = -9223372036854775810
p a.truncate(-1), a.ceil(-1), a.floor(-1)
p (a + 1).truncate(-1), (a - 1).truncate(-1)
p (-a).truncate(-1), (-90).truncate(-1)
p (-4611686018427387910).truncate(-1)
x = [a, :other].first
p x.truncate(-1), x.truncate(0)
