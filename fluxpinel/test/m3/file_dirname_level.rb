p File.dirname("//a/b/c", 0)
p File.dirname("//a/b/c", 2)
p File.dirname("a/b", 1_000_000)
begin
  File.dirname("x", -1)
rescue ArgumentError => e
  puts e.message
end
