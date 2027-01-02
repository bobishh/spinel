# The variables that are no object's, read and stored by a host: an ivar of a
# class or a module, a class variable, an ivar of main and a global
# (sp_ext_var_get, sp_ext_var_set).
class Item
  def initialize(n) = @n = n
  attr_reader :n
end

$count = 1
$limit = 4611686018427387904
$ratio = 1.5
$name = "abc"
$mode = :on
$debug = false
$list = [1, 2]
$words = ["a"]
$table = { "a" => 1 }
$item = Item.new(3)
$maybe = "x"
$maybe = nil if ARGV.size == 0
$mixed = 1
$mixed = "s" if ARGV.size == 9
alias $tally $count
@total = 10
@label = "main"

module Vars
  @hits = 5
  @tag = "t"
  @items = [1.5]
  @@seen = 7
  @@last = nil
  @@last = "z" if ARGV.size == 9
  @on = true

  def self.globals
    [$count + 1, $ratio * 2, $name.size, $mode, $debug ? 1 : 2, $list.sum, $words.join("-"), $table["a"],
     $item.n, $maybe ? $maybe.size : -1, $mixed]
  end
  # what a literal in the program holds says nothing of a host's value
  def self.elements = [$list[1], $list.first, ($words[0].size rescue $!.class.name), $words.size]
  def self.near = ($limit + 1 rescue $!.class.name)
  def self.main = TOPLEVEL_GET.call
  def self.own = [@hits + 1, @tag.size, @items.sum, @on ? 1 : 2, @cfg, @late ? @late.size : -1]
  def self.start = @late = [1]
  def self.cvars = [@@seen + 1, @@last ? @@last.size : -1]
  # never set by the program
  def self.unset = [$option, @cfg]
  def self.bump = ($count += 1; @hits += 1; @@seen += 1; 0)
  # the runtime's, and a cell of the compiler's for the def that ran: no name of a host's
  def self.runtime = [$stdout.class, $LOAD_PATH.class, $VERBOSE, $FILENAME, twice]
  def self.twice = 1
  if ARGV.size == 0
    def self.twice = 2
  end
  def self.twice_again = twice
end

# (sp_ext_const_read: the constants that code of the program reads)
LIMIT = 10
UNREAD = 3
module Lim
  MAX = LIMIT + 1
  GIVEN = 4
  Row = Struct.new(:a)
  OPT ||= 2
  def self.max = MAX
  def self.get = const_get(:BY_NAME)
  BY_NAME = [1]
  ALSO_UNREAD = "x"
end

class Base
  @@shared = 1
  def self.shared = @@shared
  def self.now = level
  class << self
    attr_accessor :level
  end
  self.level = 2
end
class Sub < Base
  def self.sub_shared = @@shared + 1
  def self.now = level
end
# a method of a module that extends itself reads an ivar the program never sets
module Own
  extend self
  def opt = @opt
  def self.own_opt = opt
end
def main_vars = [@total + 1, @label.size, @never]
TOPLEVEL_GET = method(:main_vars)
