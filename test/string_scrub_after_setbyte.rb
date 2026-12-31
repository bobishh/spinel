# Writing a byte invalidates the coderange, even for an ASCII result.
def check_scrub(s)
  p s.scrub(1).bytes
rescue TypeError
  p :unchecked
end

["abc", "aé", "abc".b].each do |src|
  s = src.dup
  p s.valid_encoding?
  s.setbyte(0, 98)
  check_scrub(s)
  p s.valid_encoding?
  check_scrub(s)
end
