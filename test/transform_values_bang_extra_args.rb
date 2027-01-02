# A wrong receiver still gets the original bang method and evaluated arguments.
def transform(receiver)
  log = []
  begin
    (log << :recv; receiver).transform_values!((log << :arg; 7)) { |v| log << :block; v }
  rescue NoMethodError => e
    p [e.name, e.args, e.receiver, log]
  rescue ArgumentError
    p [:arity, log]
  end
end
transform(nil)
transform({1 => 2})
transform([3])
log = []
p nil&.transform_values!((log << :arg; 7)) { |v| v }
p log
