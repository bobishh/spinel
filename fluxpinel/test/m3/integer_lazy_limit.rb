# A blockless integer walk keeps its limit until the enumerator is used.
def check(enum)
  p enum.class
  [:size, :first, :next].each do |name|
    begin
      p enum.public_send(name)
    rescue ArgumentError => e
      p e.class
    end
  end
end

check(1.upto("3"))
check(3.downto("1"))
check(1.upto(2.5))
check(3.downto(2))
check(1.upto(2**70))
