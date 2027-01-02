# A program whose constants a script gives other values (plugins/limits.rb).
LIMIT = 10

class Conf
  MAX = 3
  UNREAD = 1

  module Names
    FIRST = "a"
  end

  def self.show = "#{LIMIT} #{MAX} #{Names::FIRST}"
end

load File.join(__dir__, "../plugins", "#{ARGV[0]}.rb")
puts Conf.show
