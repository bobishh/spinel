def missing(hash)
  {point: hash} => {point: {x:, y:}}
  p [x, y]
rescue NoMatchingPatternKeyError => e
  GC.start
  p [e.key, e.matchee.equal?(hash), e.matchee, x]
end
missing({x: 1})
missing({x: 1, y: 2})

class Record
  def deconstruct_keys(keys) = {id: 1}
end
begin
  case Record.new
  in {name:} then p name
  end
rescue NoMatchingPatternKeyError => e
  p [e.key, e.matchee]
end

hash = {id: 1}
begin
  hash => {id:, name:, **rest}
rescue NoMatchingPatternKeyError => e
  p [e.key, e.matchee.equal?(hash), e.matchee]
end

class WithExtra
  def deconstruct_keys(keys)
    p keys
    values = {x: 1, y: 2}
    keys ? values.slice(*keys) : values
  end
end
p((WithExtra.new in {x:, **nil}))
p((WithExtra.new in {x:, **}))
