# Safe navigation must skip the mapping on nil and evaluate it once on a Hash.
def remap(present, key, other)
  log = []
  h = present ? {key => other} : nil
  result = h&.transform_keys((log << :argument; {key => other}))
  p [result, log, h]
end
remap(false, "1".to_i, "2".to_i)
remap(true, "1".to_i, "2".to_i)
