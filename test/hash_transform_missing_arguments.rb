# A lowered Hash walk must report the original call on a missing receiver.
def trial(index)
  h = [nil, {1 => 2}][index]
  log = []
  begin
    p h.transform_keys((log << :mapping; {1 => 3})) { |k| k }
  rescue NoMethodError => e
    p [e.name, e.args, e.receiver.nil?]
  end
  begin
    p h.transform_keys!({1 => 4}) { |k| k }
  rescue NoMethodError => e
    p [e.name, e.args, e.receiver.nil?]
  end
  begin
    p h.transform_values! { |v| v + 1 }
  rescue NoMethodError => e
    p [e.name, e.args, e.receiver.nil?]
  end
  begin
    p h.transform_values((log << :one; 5), (log << :two; 6)) { |v| v }
  rescue NoMethodError => e
    p [e.name, e.args, e.receiver.nil?]
  rescue ArgumentError => e
    p e.class
  end
  p log
end
trial(ARGV.size)
trial(ARGV.size + 1)
