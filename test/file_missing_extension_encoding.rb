# An absent extension is a binary String. Nonempty ones retain the path's encoding.
["", ".profile", "/a/...b", "a.", "x.rb/"].each do |name|
  ext = File.extname(name)
  p [ext, ext.encoding.name]
end
p "".encoding.name
