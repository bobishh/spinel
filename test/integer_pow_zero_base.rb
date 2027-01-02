# An exponent of zero still needs the modulus. A positive exponent
# of zero returns zero even when the modulus is zero.
p (0.pow(3, 0) rescue $!.class)
p (0.pow(0, 0) rescue $!.class)
p (0.pow(-1, 0) rescue $!.class)
p (3.pow(2, 0) rescue $!.class)
p (0.pow(2**70, 0) rescue $!.class)
p (0.pow(2, nil) rescue $!.class)
