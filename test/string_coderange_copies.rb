def replacement(s)
  p s.scrub("é".b).bytes
rescue Encoding::CompatibilityError
  puts "incompatible"
end
def fresh
  ["f09f9982"].pack("H*").force_encoding("UTF-8")
end

s = fresh
p s.gsub!("a") { "A" }
replacement(s)
t = fresh
t.gsub!("a") { "A" }
replacement(t)
u = fresh.freeze
replacement(u.clone)
v = fresh
p v.valid_encoding?
replacement(v.freeze.clone)
w = [fresh, 1][ARGV.size]
p w.gsub!("a") { "A" }
replacement(w)

def miss(s, pattern)
  p s.gsub!(pattern) { "A" }
  p s.scrub("\x80").bytes
rescue ArgumentError
  puts "bad replacement"
end
miss(fresh.force_encoding("ASCII-8BIT"), "a")
miss(fresh.force_encoding("ASCII-8BIT"), "a".b)
miss(fresh, "a".b)
miss(fresh, "a")

def retag(bytes)
  s = [bytes].pack("H*").force_encoding("UTF-8")
  s.force_encoding("ASCII-8BIT")
  s.scrub("é".b)
  s.force_encoding("UTF-8")
  p s.scrub("\x80").bytes
rescue => e
  p e.class
end
retag("61")
retag("c3a9")
