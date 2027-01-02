# A call on a Regexp variable that holds nil is NoMethodError, or what nil
# answers, in each kind of variable: it used to answer as an empty pattern
# (`source` was "", `options` 0) or with a TypeError.
def t = (p yield rescue puts "#{$!.class}: #{$!.message}")

class K
  attr_reader :r
  @@c = /c/
  @@c = nil if ARGV.size == 0

  def initialize(on)
    @r = /a/
    @r = nil unless on
  end

  def start = @late = /b/
  def own = [(@r.source rescue 1), (@r.options rescue 2), (@r.names rescue 3), (@r.match?("a") rescue 4), (@r.match("a") rescue 5)]
  def source = @r.source
  def match?(s) = @r.match?(s)
  def match(s) = @r.match(s)
  def casefold? = @r.casefold?
  def named = @r.named_captures
  def encoding = @r.encoding
  def timeout = @r.timeout
  def block = @r.match("a") { |m| m[0] }
  def tilde = ~@r
  def tilde_local = (r = @r; ~r)
  def late = @late.source
  def late_match = @late.match?("b")
  def cvar = @@c.source
  def cvar_match = @@c.match("c")
  # nil's own answers
  def nils = [@r.to_s, @r.inspect, @r.nil?, @r == /a/, @r =~ "a", @r === "a", @r.hash == nil.hash, @r&.source, @r.dup, @r.frozen?]
end

[K.new(true).tap(&:start), K.new(false)].each do |k|
  p k.own
  t { k.source }
  t { k.match?("a") }
  t { k.match("a")[0] }
  t { k.casefold? }
  t { k.named }
  t { k.encoding }
  t { k.timeout }
  t { k.block }
  t { k.tilde }
  t { k.tilde_local }
  t { k.late }
  t { k.late_match }
  t { k.r.source }
  p k.nils
end
t { K.new(false).cvar }
t { K.new(false).cvar_match }

# main's ivar and a global, and a method that reads one before its write
@m = /m/
@m = nil if ARGV.size == 0
t { @m.source }
t { @m.match?((puts "arg"; "m")) }
def unset = $unset_re.source
t { unset }
$unset_re = /g/
t { unset }
# a parameter that a send hands nil
def handed(r) = r.source
t { handed(/h/) }
t { send(ARGV.size == 0 ? :handed : :p, nil) }

# a method of Object or Kernel is nil's too
class Object
  def of_object = "object #{self.class}"
end
module Kernel
  def of_kernel = "kernel #{self.class}"
end
class Roots
  def set = @v = /a/
  def o = @v.of_object
  def k = @v.of_kernel
end
roots = Roots.new
t { roots.o }
t { roots.k }
roots.set
t { roots.o }
t { roots.k }
