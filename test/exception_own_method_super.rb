# A `super` from an exception class's own exception, set_backtrace, hash, eql?,
# dup, clone, frozen? or freeze reaches the builtin's.
def t = (yield rescue "#{$!.class}: #{$!.message}")
class Same < StandardError
  def exception(*a) = super
end
e = Same.new("m")
p t { e.exception("z").message }, t { e.exception("z").class }, t { e.exception.equal?(e) }, t { e.exception("z").equal?(e) }, e.message
begin; raise e, "again"; rescue => x; p x.message, x.class; end

class Dflt < StandardError
  def exception(m = "dflt") = super
end
e = Dflt.new("m")
p t { e.exception("z").message }, t { e.exception.message }

class Bang < StandardError
  def exception(m) = super(m + "!")
end
e = Bang.new("m")
p t { e.exception("z").message }, t { e.exception("z").is_a?(Bang) }
begin; raise e, "q"; rescue => x; p x.message; end

class Hashed < StandardError
  def hash = super
end
e = Hashed.new("m")
p t { e.hash == e.hash }, t { e.hash.class }, t { Hashed.new("m").hash == Hashed.new("m").hash }
h = { e => 1 }
p h[e], h[Hashed.new("m")]

class Shown < StandardError
  def hash = super + 1
  def eql?(o) = super
  def to_s = "s" + super
  def inspect = "<" + super + ">"
end
e = Shown.new("m")
p t { e.hash == e.hash }, t { e.eql?(e) }, t { e.eql?(Shown.new("m")) }, e.to_s, e

class Kept < StandardError
  def set_backtrace(b) = super
  def dup = super
  def clone(**k) = super
  def frozen? = super
  def freeze = super
end
e = Kept.new("m")
p t { e.set_backtrace(["a:1"]) }, t { e.backtrace }, t { e.dup.message }, t { e.clone.message }, t { e.frozen? }, t { e.freeze.frozen? }
