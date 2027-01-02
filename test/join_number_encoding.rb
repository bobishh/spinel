# Array#join of a leading Rational or Complex starts in US-ASCII.
p [1r].join.encoding, [(2**100).to_r, 1].join(",").encoding
p [1i].join.encoding, [[1r], 2].join.encoding
p [1r, "é"].join.encoding, ["é", 1r].join.encoding
p [1r, "\xff".b].join.encoding
