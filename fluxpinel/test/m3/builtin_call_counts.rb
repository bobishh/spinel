# Evaluate the operands before rejecting an invalid count. No receiver
# should be changed and no block should run on a rejected call.
[+"a", [], 7, {}].each do |receiver|
  log = []
  begin
    receiver.<<((log << :first; 1), (log << :second; 2)) { log << :block }
  rescue StandardError => error
    p [error.class, receiver, log]
  end
  begin
    receiver.send(:<<)
  rescue StandardError => error
    p error.class
  end
end
[[], {}].each do |receiver|
  begin
    receiver.count(1, 2)
  rescue StandardError => error
    p error.class
  end
end
p "abc".count("a-z", "ab")
class Sink
  def <<(x, y) = [x, y]
end
p Sink.new.<<(1, 2)
