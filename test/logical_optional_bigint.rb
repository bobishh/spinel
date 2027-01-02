# spinel: int64
# A present Integer, even zero, must survive widening to the fallback's
# type. The falsy arm of && must still be nil when the return is boxed.
def fallback(n) = n || 2**64
def guarded(n) = n && 2**64

p fallback(0), fallback(nil), fallback(-7)
p guarded(0), guarded(nil), guarded(-7)
