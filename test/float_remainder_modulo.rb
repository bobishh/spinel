# Numeric#remainder subtracts the divisor from the modulo result when
# signs differ. The intermediate addition can round away low bits.
p (-1.75).remainder(1e19)
p 1.75.remainder(-1e19)
p (-0.1).remainder(1.0) == (-0.1 % 1.0) - 1.0
p (-7.0).remainder(2.5)
p (-4.0).remainder(2.0)
p (-3.0).remainder(Float::INFINITY)
x = [-1.75, nil, :other].first
p x.remainder(1e19)
p (x.remainder(0.0) rescue $!.class)
