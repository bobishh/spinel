require "strscan"

s = StringScanner.new("a")
s.scan(/(?<letter>a)(?<digit>1)?/)
p s.named_captures.map { |k, v| [k, k.encoding.name, v] }
s.check(/(?<other>b)(?<other>c)?/)
p [s.matched?, s.captures, s[:other], s.values_at(0), s.named_captures]
s.reset
p s.named_captures
s.scan_until(/(?<next>z)/)
p s.named_captures
s.scan("z")
p s.named_captures
