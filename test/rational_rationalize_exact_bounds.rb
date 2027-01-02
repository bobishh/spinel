# An exact tolerance must not move an endpoint just past an integer.
p Rational(-814, 10).rationalize(Rational(224, 10))
p Rational(-183, 10).rationalize(Rational(393, 10))
p Rational(814, 10).rationalize(Rational(-224, 10))
p Rational(5, 12).rationalize(Rational(1, 12))
r = [Rational(-814, 10), :other].first
e = [Rational(224, 10), :other].first
p r.rationalize(e)
p r.rationalize(0)
p Rational(-814, 10).rationalize(22.4)
