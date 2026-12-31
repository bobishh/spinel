# An ASCII format sets the encoding and coderange of the whole buffer,
# including the bytes already there. Raw directives keep its encoding.
def pack_into(values, format, buffer)
  result = values.pack(format, buffer: buffer)
  p [result.equal?(buffer), buffer.bytes, buffer.encoding.name, buffer.valid_encoding?, buffer.ascii_only?]
end

pack_into(["a"], "m0", "".b)
pack_into(["a"], "m", +"é")
pack_into([""], "M", +"prefix")
pack_into(["a"], "u", "x".b)
pack_into([], "", +"é")
pack_into([65], "U", "".b)
pack_into([65], "C", +"prefix")
pack_into([65], "C", "x".dup.force_encoding("US-ASCII"))
pack_into([65], "@1C", "abc".dup.force_encoding("US-ASCII"))
pack_into(["a", 65], "m0C", "".b)
begin
  pack_into(["a"], "m0", "frozen".freeze)
rescue FrozenError => e
  p e.class
end
