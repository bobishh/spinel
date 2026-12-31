def check(k)
  h = k == 0 ? {"a" => 1, "b" => 2} : nil
  begin
    result = h.transform_values!((puts "value"; 1)) { |*a| break :stop if a.size > 2; a[0] }
    p result
  rescue => e
    p e.class
  end
  begin
    result = h.transform_keys!((puts "key"; {}), (puts "extra"; 1)) { |*a| break :stop if a.size > 2; a[0] }
    p result
  rescue => e
    p e.class
  end
  p h
end
check(ARGV.size)
check(ARGV.size + 1)
