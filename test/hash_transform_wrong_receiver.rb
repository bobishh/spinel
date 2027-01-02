# A missing bang method must fail before the Hash walk or its block runs.
begin
  [1].transform_values! { puts "called" }
rescue NoMethodError => e
  p e.name, e.receiver
end
begin
  nil.transform_keys! { |k| k }
rescue NoMethodError => e
  p e.name, e.receiver
end
def change(x)
  x.transform_values! { |v| v + 1 }
rescue NoMethodError => e
  [e.name, e.receiver]
end
p change([1]), change({a: 2}), change(nil)
p nil&.transform_values! { puts "called" }
# The check reads ::Hash and ::NoMethodError, not the module's own.
module Shadow
  class Hash; end
  class NoMethodError; end
  def self.change(x) = x.transform_values! { |v| v + 1 }
end
p Shadow.change({a: 2})
begin
  Shadow.change(3)
rescue NoMethodError => e
  p e.name
end
