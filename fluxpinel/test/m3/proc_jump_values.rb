def escape
  proc { |x| return x }
end

def observe
  yield
rescue LocalJumpError => e
  GC.start
  p [e.message, e.reason, e.exit_value]
end

pr = escape
observe { pr.call([1, 2]) }
observe { pr[false] }
observe { proc { break :early }.call }
p -> { return :local }.call
observe { Fiber.new { break :fiber }.resume }
