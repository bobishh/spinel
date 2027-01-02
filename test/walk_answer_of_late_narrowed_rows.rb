# `rows(v).each { }` answers the Array the walk ran over. Where only the last
# pass of the analysis finds that the rows are all Arrays of Strings, what the
# walk's value is stored in (a method's answer, a local, an ivar) holds the
# same Array: the C did not compile, or the length read 0.
require "json"

def str(value)
  value if value.is_a?(String)
end

def pairs(v)
  [["k", str(v)]]
end

def show(v)
  pairs(v).each { |pair| p pair }
end

def indexed(v)
  pairs(v).each_with_index { |pair, i| p [i, pair] }
end

def branch(v)
  if v
    pairs(v).reverse_each { |pair| p pair }
  else
    nil
  end
end

def yielding(v)
  yield :start
  pairs(v).each { |pair| p pair }
end

def chained(v)
  pairs(v).each { |pair| p pair }.each { |k, s| p [s, k] }
end

def kept(v)
  list = pairs(v).each_with_index { |pair, _| p pair }
  @list = pairs(v).each { |pair| p pair }
  p list.size, @list.size
  list
end

def lambda_answer(v)
  -> { pairs(v).each { |pair| p pair } }.call
end

def size_of(rows) = rows.size

x = JSON.parse('"x"')
[x, 1].each do |v|
  p show(v).size, indexed(v).size, branch(v).size
  p yielding(v) { |s| p s }.size
  p chained(v), kept(v), lambda_answer(v)
  p size_of(pairs(v).each { |pair| p pair })
end
p branch(nil)
