# the value of a constant that compiled code reads is built in there
def try
  yield
rescue NotImplementedError => e
  puts e.message
end

try { Object.const_set(:LIMIT, 11) }
try { Object::LIMIT = 12 }
try { Conf::MAX += 1 }
try { Conf::Names::FIRST, = "b" }
try { Conf.const_set("Names", 1) }
class Conf
  begin
    MAX = 15
  rescue NotImplementedError => e
    puts e.message
  end
end
try { Conf.send(:remove_const, :MAX); Conf::MAX = 4 }
# one that it does not read, and those of the script itself
Conf.send(:remove_const, :UNREAD)
Conf::UNREAD = 2
Conf::OWN = 1
Conf.send(:remove_const, :OWN)
Conf::OWN = 5
LIMIT2 = 6
p [Conf::UNREAD, Conf::OWN, LIMIT2, LIMIT]
