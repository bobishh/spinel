# Each nested array joins as its own path before the outer join.
p File.join("dir///", "/name")
p File.join("dir/", "//name")
p File.join("dir///", "name")
p File.join("dir///", ["", "name"])
p File.join("//", [["/name", "leaf"]])
p File.join("dir", [])
p File.join("dir", [[], "a"])
bad = "a\0b"
begin
  p File.join("dir", bad)
rescue ArgumentError => e
  puts e.message
end
begin
  p File.join("dir", ["leaf", bad])
rescue ArgumentError => e
  puts e.message
end

class BadJoinPath
  def to_path = "bad\0name"
end
begin
  p File.join("dir", [BadJoinPath.new])
rescue ArgumentError => e
  puts e.message
end
