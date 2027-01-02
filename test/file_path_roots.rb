# An absolute path keeps its leading separators. A separator added by
# expansion is not part of the root. Only expand_path expands a tilde.
p File.expand_path("//a//b/../c", "/base")
p File.absolute_path("///a/../../.", "/base")
p File.expand_path("../x", "//")
p File.absolute_path("x", "/")
p File.absolute_path("~/x", "/base")
bad = "a\0b"
begin
  p File.expand_path(bad, "/base")
rescue ArgumentError => e
  puts e.message
end
begin
  p File.absolute_path("/x", bad)
rescue ArgumentError => e
  puts e.message
end
begin
  p File.absolute_path?(bad)
rescue ArgumentError => e
  puts e.message
end
begin
  p File.fnmatch?("*", bad)
rescue ArgumentError => e
  puts e.message
end
begin
  p File.fnmatch(bad, "a")
rescue ArgumentError => e
  puts e.message
end
